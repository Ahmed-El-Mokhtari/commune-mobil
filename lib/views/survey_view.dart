import 'package:flutter/material.dart';

import '../models/survey_constants.dart';
import '../models/survey_form_data.dart';
import '../services/survey_service.dart';
import '../theme.dart';
import '../utils/validators.dart';
import '../widgets/survey_steps.dart';
import 'saved_confirmation_view.dart';

/// Questionnaire de satisfaction en 7 étapes (réponses enregistrées sur l'appareil).
class SurveyView extends StatefulWidget {
  const SurveyView({super.key});

  @override
  State<SurveyView> createState() => _SurveyViewState();
}

class _SurveyViewState extends State<SurveyView> {
  static const int _lastStep = 6;

  final _data = SurveyFormData();
  final _service = SurveyService();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _commentCtrl = TextEditingController();

  int _step = 0;
  int _question = 0;
  String? _nameError, _emailError, _stepError;

  final Set<String> _improvements = {};
  bool _other = false;
  SubmitStatus _status = SubmitStatus.idle;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _commentCtrl.dispose();
    super.dispose();
  }

  bool _validateRegister() {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    String? nErr;
    if (name.isEmpty) {
      nErr = 'يرجى إدخال الاسم الكامل.';
    } else if (name.length < 3) {
      nErr = 'يجب أن يحتوي الاسم على 3 أحرف على الأقل.';
    }
    final eErr = Validators.email(email);
    setState(() {
      _nameError = nErr;
      _emailError = eErr;
    });
    if (nErr == null && eErr == null) {
      _data.name = name;
      _data.email = email;
      return true;
    }
    return false;
  }

  void _goTo(int step) {
    FocusScope.of(context).unfocus();
    setState(() {
      _step = step;
      _stepError = null;
    });
  }

  void _next() {
    switch (_step) {
      case 0:
        if (_validateRegister()) _goTo(1);
        break;
      case 1:
        if (_data.sex == null && _data.age == null) {
          setState(() => _stepError = 'يرجى تحديد الجنس والفئة العمرية.');
        } else if (_data.sex == null) {
          setState(() => _stepError = 'يرجى تحديد الجنس.');
        } else if (_data.age == null) {
          setState(() => _stepError = 'يرجى تحديد الفئة العمرية.');
        } else {
          _goTo(2);
        }
        break;
      case 2:
        if (_data.office == null) {
          setState(() => _stepError = 'يرجى اختيار مكتب للمتابعة.');
        } else {
          _question = 0;
          _goTo(3);
        }
        break;
      case 3:
        if (_data.ratings[_question] == null) {
          setState(() => _stepError = 'يرجى اختيار تقييم قبل المتابعة.');
        } else if (_question < SurveyConstants.questions.length - 1) {
          setState(() {
            _question++;
            _stepError = null;
          });
        } else {
          _goTo(4);
        }
        break;
      case 4:
        if (_data.resolved == null) {
          setState(() => _stepError = 'يرجى الإجابة بنعم أو لا للمتابعة.');
        } else {
          _goTo(5);
        }
        break;
      case 5:
        if (_improvements.isEmpty && !_other) {
          setState(() => _stepError = 'يرجى اختيار خيار واحد على الأقل.');
          return;
        }
        // Même ordre qu'auparavant : options puis "Autre".
        _data.improvements = [
          for (final c in SurveyConstants.improvements)
            if (_improvements.contains(c.value)) c.value,
          if (_other) SurveyConstants.otherValue,
        ];
        _data.comment = _other ? _commentCtrl.text.trim() : '';
        _goTo(_lastStep);
        break;
    }
  }

  void _prev() {
    if (_status == SubmitStatus.saving) return;
    if (_step == 3 && _question > 0) {
      setState(() {
        _question--;
        _stepError = null;
      });
    } else if (_step == 3) {
      _goTo(2);
    } else if (_step > 0) {
      _goTo(_step - 1);
    }
  }

  Future<void> _save() async {
    if (_status == SubmitStatus.saving) return;
    setState(() => _status = SubmitStatus.saving);
    try {
      await _service.saveLocally(_data);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => const SavedConfirmationView(
            title: 'شكراً لمشاركتكم',
            message: 'تم تسجيل تقييمكم بنجاح. رأيكم يساعدنا على تحسين الخدمات المقدمة للمواطنين.',
            showMyRequests: false,
          ),
        ),
      );
    } catch (_) {
      if (mounted) setState(() => _status = SubmitStatus.error);
    }
  }

  Widget _body() {
    switch (_step) {
      case 0:
        return RegisterStep(
          nameCtrl: _nameCtrl,
          emailCtrl: _emailCtrl,
          nameError: _nameError,
          emailError: _emailError,
          onSubmit: _next,
        );
      case 1:
        return DemographicsStep(
          sex: _data.sex,
          age: _data.age,
          error: _stepError,
          onSex: (v) => setState(() {
            _data.sex = v;
            _stepError = null;
          }),
          onAge: (v) => setState(() {
            _data.age = v;
            _stepError = null;
          }),
        );
      case 2:
        return OfficeStep(
          office: _data.office,
          error: _stepError,
          onSelect: (v) => setState(() {
            _data.office = v;
            _stepError = null;
          }),
        );
      case 3:
        return RatingStep(
          question: _question,
          rating: _data.ratings[_question],
          error: _stepError,
          onRate: (v) => setState(() {
            _data.ratings[_question] = v;
            _stepError = null;
          }),
        );
      case 4:
        return ResolvedStep(
          resolved: _data.resolved,
          error: _stepError,
          onSelect: (v) => setState(() {
            _data.resolved = v;
            _stepError = null;
          }),
        );
      case 5:
        return ImprovementsStep(
          selected: _improvements,
          other: _other,
          commentCtrl: _commentCtrl,
          error: _stepError,
          onToggle: (v) => setState(() {
            _improvements.contains(v) ? _improvements.remove(v) : _improvements.add(v);
            _stepError = null;
          }),
          onOther: (v) => setState(() {
            _other = v;
            if (!v) _commentCtrl.clear();
            _stepError = null;
          }),
        );
      default:
        return SummaryStep(data: _data, status: _status, onSave: _save);
    }
  }

  /// Avancement global (sans numéros) : les 8 questions comptent dans l'étape 4.
  double get _progress {
    var done = _step.toDouble();
    if (_step == 3) done += _question / SurveyConstants.questions.length;
    return (done + 1) / (_lastStep + 1);
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final bottom = MediaQuery.of(context).padding.bottom;
    final showNav = _step < _lastStep;
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _prev();
      },
      child: Scaffold(
        body: Column(
          children: [
            // ----- en-tête -----
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(8, top + 8, 20, 18),
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.orangeDk, AppColors.orange, AppColors.orangeSoft]),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              child: Column(
                children: [
                  Row(children: [
                    IconButton(
                      tooltip: 'رجوع',
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const Expanded(
                      child: Text('تقييم الخدمات',
                          style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800)),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: _progress),
                        duration: const Duration(milliseconds: 300),
                        builder: (context, value, _) => LinearProgressIndicator(
                          value: value,
                          minHeight: 6,
                          color: Colors.white,
                          backgroundColor: const Color(0x40FFFFFF),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // ----- contenu de l'étape -----
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: SingleChildScrollView(
                  key: ValueKey('$_step-$_question'),
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.all(20),
                  child: _body(),
                ),
              ),
            ),
            // ----- navigation -----
            if (showNav)
              Container(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 12 + bottom),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Row(children: [
                  if (_step > 0) ...[
                    OutlinedButton.icon(
                      onPressed: _prev,
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text('السابق'),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _next,
                      iconAlignment: IconAlignment.end,
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: const Text('التالي'),
                    ),
                  ),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}
