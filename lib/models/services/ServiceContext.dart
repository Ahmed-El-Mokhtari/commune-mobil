import 'package:flutter/material.dart';

import '../requests/citizen_request.dart';
import '../../views/announcements/ViewAnnonce.dart';
import '../../views/requests/RequestFormView.dart';
import '../../views/survey/SurveyView.dart';

/// Un service accessible depuis l'accueil et depuis l'onglet « الخدمات ».
class ServiceEntry {
  final String title;
  final String subtitle; // court : carte de l'accueil
  final String description; // plus détaillé : onglet « الخدمات »
  final IconData icon;
  final Widget Function() builder;

  const ServiceEntry({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.builder,
  });

  void open(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => builder()));
  }
}

final ServiceEntry surveyService = ServiceEntry(
  title: 'تقييم الخدمات',
  subtitle: 'شاركنا رأيك',
  description: 'قيّموا جودة الخدمات الإدارية التي استفدتم منها.',
  icon: Icons.star_rounded,
  builder: () => const SurveyView(),
);

final ServiceEntry announcementsService = ServiceEntry(
  title: 'الإعلانات',
  subtitle: 'آخر المستجدات',
  description: 'تابعوا أخبار الجماعة وإعلاناتها وأشغالها.',
  icon: Icons.campaign_rounded,
  builder: () => const AnnouncementsView(),
);

final ServiceEntry complaintsService = ServiceEntry(
  title: 'الشكايات',
  subtitle: 'سجّلوا شكاية',
  description: 'سجّلوا شكاية متعلقة بالخدمات الإدارية للجماعة.',
  icon: Icons.edit_note_rounded,
  builder: () => const RequestFormView(type: RequestType.complaint),
);

final ServiceEntry reportsService = ServiceEntry(
  title: 'التبليغات',
  subtitle: 'بلّغوا عن مشكل',
  description: 'بلّغوا عن مشكل في الطريق أو الإنارة أو النظافة.',
  icon: Icons.report_problem_rounded,
  builder: () => const RequestFormView(type: RequestType.report),
);
