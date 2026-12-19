import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/request_categories.dart';
import '../models/citizen_request.dart';
import '../services/attachment_service.dart';
import '../services/local_storage_service.dart';
import '../services/location_service.dart';
import '../theme.dart';
import '../utils/validators.dart';
import '../widgets/attachment_picker.dart';
import '../widgets/location_picker.dart';
import 'saved_confirmation_view.dart';

/// Formulaire d'une شكاية (réclamation) ou d'un تبليغ (signalement).
/// Les deux sont des fonctionnalités distinctes : le signalement ajoute la localisation GPS.
class RequestFormView extends StatefulWidget {
  final RequestType type;
  const RequestFormView({super.key, required this.type});

  @override
  State<RequestFormView> createState() => _RequestFormViewState();
}

class _RequestFormViewState extends State<RequestFormView> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();

  final _attachments = AttachmentService();
  final _locationService = LocationService();

  String? _category;
  String? _categoryError;
  PickedAttachment? _attachment;
  double? _latitude;
  double? _longitude;
  String? _locationError;
  bool _locating = false;
  bool _saving = false;
  bool _showErrors = false;

  bool get _isReport => widget.type == RequestType.report;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _descCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickAttachment(AttachmentSource source) async {
    try {
      final picked = await _attachments.pick(source);
      if (picked != null && mounted) setState(() => _attachment = picked);
    } catch (_) {
      if (mounted) _snack('تعذر الوصول إلى الكاميرا أو المعرض. تحققوا من أذونات التطبيق.');
    }
  }

  Future<void> _locate() async {
    setState(() {
      _locating = true;
      _locationError = null;
    });
    final result = await _locationService.getCurrentLocation();
    if (!mounted) return;
    setState(() {
      _locating = false;
      if (result.ok) {
        _latitude = result.latitude;
        _longitude = result.longitude;
      } else {
        _locationError = result.error;
      }
    });
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    setState(() => _showErrors = true);
    final formOk = _formKey.currentState?.validate() ?? false;
    final categoryOk = _category != null;
    setState(() => _categoryError = categoryOk
        ? null
        : (_isReport ? 'يرجى اختيار نوع التبليغ.' : 'يرجى اختيار موضوع الشكاية.'));
    if (!formOk || !categoryOk) return;

    setState(() => _saving = true);
    try {
      final storage = LocalStorageService.instance;
      final id = await storage.reserveId(widget.type);
      String? attachmentPath;
      if (_attachment != null) {
        attachmentPath = await _attachments.persist(_attachment!, id);
      }
      final address = _addressCtrl.text.trim();
      final request = CitizenRequest(
        id: id,
        type: widget.type,
        category: _category!,
        fullName: _nameCtrl.text.trim(),
        phone: Validators.normalizePhone(_phoneCtrl.text),
        description: _descCtrl.text.trim(),
        createdAt: DateTime.now(),
        attachmentPath: attachmentPath,
        attachmentIsVideo: _attachment?.isVideo ?? false,
        latitude: _isReport ? _latitude : null,
        longitude: _isReport ? _longitude : null,
        address: _isReport && address.isNotEmpty ? address : null,
      );
      await storage.saveRequest(request);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => SavedConfirmationView(
            title: _isReport ? 'تم تسجيل التبليغ بنجاح' : 'تم تسجيل الشكاية بنجاح',
            message: 'شكراً لكم على تواصلكم مع جماعة بركان. '
                'يمكنكم الاطلاع على ${_isReport ? 'تبليغكم' : 'شكايتكم'} في أي وقت من صفحة «طلباتي».',
            requestId: id,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      _snack('تعذر تسجيل الطلب. يرجى المحاولة مجدداً.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = RequestCategories.of(widget.type);
    final autoValidate = _showErrors ? AutovalidateMode.always : AutovalidateMode.disabled;
    return Scaffold(
      appBar: buildAppBar(_isReport ? 'التبليغات' : 'الشكايات'),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              Text(
                _isReport
                    ? 'بلّغوا عن مشكل في الفضاء العمومي أو البنية التحتية للجماعة.'
                    : 'سجّلوا شكاية متعلقة بالخدمات الإدارية للجماعة.',
                style: const TextStyle(fontSize: 15, height: 1.6, color: AppColors.muted),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameCtrl,
                autovalidateMode: autoValidate,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                validator: Validators.requiredName,
                decoration: fieldDecoration(label: 'الاسم الكامل *', icon: Icons.person_outline_rounded),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneCtrl,
                autovalidateMode: autoValidate,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                validator: Validators.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9\u0660-\u0669\u06F0-\u06F9+\s.\-()]')),
                ],
                decoration: fieldDecoration(
                  label: 'رقم الهاتف *',
                  hint: '06XXXXXXXX',
                  icon: Icons.phone_outlined,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                _isReport ? 'نوع التبليغ *' : 'موضوع الشكاية *',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final c in categories)
                    ChoiceChip(
                      label: Text(c),
                      selected: _category == c,
                      onSelected: (_) => setState(() {
                        _category = c;
                        _categoryError = null;
                      }),
                      showCheckmark: false,
                      selectedColor: AppColors.orange,
                      backgroundColor: Colors.white,
                      side: BorderSide(color: _category == c ? AppColors.orange : AppColors.border),
                      labelStyle: TextStyle(
                        fontFamily: kFontFamily,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: _category == c ? Colors.white : AppColors.text,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                    ),
                ],
              ),
              if (_categoryError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(_categoryError!, style: const TextStyle(color: AppColors.error, fontSize: 13)),
                ),
              const SizedBox(height: 22),
              TextFormField(
                controller: _descCtrl,
                autovalidateMode: autoValidate,
                minLines: 4,
                maxLines: 8,
                keyboardType: TextInputType.multiline,
                validator: (v) => Validators.requiredText(
                    v, _isReport ? 'يرجى وصف المشكل.' : 'يرجى كتابة وصف الشكاية.'),
                decoration: fieldDecoration(
                  label: _isReport ? 'وصف المشكل *' : 'وصف الشكاية *',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 18),
              AttachmentPicker(
                value: _attachment,
                onPick: _pickAttachment,
                onRemove: () => setState(() => _attachment = null),
              ),
              if (_isReport) ...[
                const SizedBox(height: 18),
                LocationPicker(
                  latitude: _latitude,
                  longitude: _longitude,
                  locating: _locating,
                  error: _locationError,
                  addressController: _addressCtrl,
                  onLocate: _locate,
                  onClear: () => setState(() {
                    _latitude = null;
                    _longitude = null;
                  }),
                ),
              ],
              const SizedBox(height: 26),
              FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: _saving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                    : const Icon(Icons.save_alt_rounded),
                label: Text(_saving
                    ? 'جاري التسجيل...'
                    : (_isReport ? 'تسجيل التبليغ' : 'تسجيل الشكاية')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
