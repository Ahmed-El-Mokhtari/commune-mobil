import 'package:flutter/material.dart';

import '../../models/commune/OurInfo-Text.dart';
import '../../models/survey/SurveyConstants.dart';
import '../../theme.dart';
import '../../services/shared/Liens.dart';
import '../../widgets/shared/app_card.dart';
import '../../widgets/shared/ltr_text.dart';
import '../../widgets/shared/service_card.dart';

/// Onglet « الجماعة » : présentation de la Commune de Berkane.
/// Les informations non fournies affichent un emplacement à compléter (voir data/commune_info.dart).
class CommuneView extends StatelessWidget {
  const CommuneView({super.key});

  Widget _placeholder() => const Row(
        children: [
          Icon(Icons.edit_note_rounded, size: 20, color: AppColors.muted),
          SizedBox(width: 8),
          Expanded(
            child: Text('سيتم إضافة هذه المعلومات لاحقاً.',
                style: TextStyle(fontSize: 14, color: AppColors.muted)),
          ),
        ],
      );

  Widget _body(String text) => SizedBox(
      width: double.infinity,
      child: Text(text, style: const TextStyle(fontSize: 15.5, height: 1.8)));

  Widget _bullets(List<String> items) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Icon(Icons.circle, size: 7, color: AppColors.orange),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(item,
                          style: const TextStyle(fontSize: 15, height: 1.6))),
                ],
              ),
            ),
        ],
      );

  Widget _section(IconData icon, String title, Widget child) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconBadge(icon: icon, color: AppColors.orange, size: 38),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(title,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              child,
            ],
          ),
        ),
      );

  Widget _textOrPlaceholder(String? text) =>
      text == null ? _placeholder() : _body(text);

  Widget _listOrPlaceholder(List<String> items) =>
      items.isEmpty ? _placeholder() : _bullets(items);

  Widget _contactRow(IconData icon, Widget value, {VoidCallback? onTap}) =>
      InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Icon(icon, size: 22, color: AppColors.orange),
              const SizedBox(width: 12),
              Expanded(
                  child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: value)),
            ],
          ),
        ),
      );

  IconData _socialIcon(String name) {
    switch (name) {
      case 'YouTube':
        return Icons.play_circle_fill_rounded;
      case 'Instagram':
        return Icons.camera_alt_rounded;
      case 'Facebook':
        return Icons.facebook;
      default:
        return Icons.alternate_email_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('الجماعة'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          // Logo officiel, affiché sans modification.
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Center(
              child: Image.asset('assets/images/logo.png',
                  height: 190, cacheHeight: 600),
            ),
          ),
          const SizedBox(height: 14),
          _section(Icons.account_balance_rounded, 'تقديم الجماعة',
              _textOrPlaceholder(CommuneInfo.presentation)),
          _section(Icons.menu_book_rounded, 'نبذة تعريفية',
              _textOrPlaceholder(CommuneInfo.about)),
          _section(
            Icons.public_rounded,
            'الموقع الجغرافي',
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _textOrPlaceholder(CommuneInfo.geographicLocation),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => openExternal(context, CommuneInfo.mapUrl),
                  icon: const Icon(Icons.map_outlined, color: AppColors.orange),
                  label: const Text('عرض على الخريطة'),
                ),
              ],
            ),
          ),
          _section(Icons.gavel_rounded, 'اختصاصات الجماعة',
              _listOrPlaceholder(CommuneInfo.competences)),
          _section(
            Icons.badge_rounded,
            'الخدمات الإدارية',
            _bullets([for (final o in SurveyConstants.offices) o.name]),
          ),
          _section(Icons.domain_rounded, 'المرافق الجماعية',
              _listOrPlaceholder(CommuneInfo.facilities)),
          _section(Icons.groups_rounded, 'معلومات المجلس الجماعي',
              _textOrPlaceholder(CommuneInfo.council)),
          _section(
            Icons.call_rounded,
            'معلومات الاتصال',
            Column(
              children: [
                _contactRow(
                  Icons.mail_outline_rounded,
                  LtrText(CommuneInfo.email,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w600)),
                  onTap: () =>
                      openExternal(context, 'mailto:${CommuneInfo.email}'),
                ),
                _contactRow(
                  Icons.phone_outlined,
                  CommuneInfo.phone == null
                      ? const Text('رقم الهاتف: سيتم إضافته لاحقاً.',
                          style:
                              TextStyle(fontSize: 14, color: AppColors.muted))
                      : LtrText(CommuneInfo.phone!,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600)),
                  onTap: CommuneInfo.phone == null
                      ? null
                      : () => openExternal(context, 'tel:${CommuneInfo.phone}'),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final s in CommuneInfo.socialLinks)
                        ActionChip(
                          avatar: Icon(_socialIcon(s.name),
                              size: 18, color: AppColors.orange),
                          label: Text(s.name),
                          backgroundColor: AppColors.orangeLt,
                          side: BorderSide.none,
                          onPressed: () => openExternal(context, s.url),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _section(
            Icons.place_rounded,
            'العنوان',
            _contactRow(
              Icons.location_on_outlined,
              Text(CommuneInfo.address,
                  style: const TextStyle(
                      fontSize: 15.5, fontWeight: FontWeight.w600)),
              onTap: () => openExternal(context, CommuneInfo.mapUrl),
            ),
          ),
          _section(Icons.schedule_rounded, 'أوقات العمل',
              _textOrPlaceholder(CommuneInfo.workingHours)),
        ],
      ),
    );
  }
}
