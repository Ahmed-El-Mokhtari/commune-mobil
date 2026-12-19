import 'package:flutter/material.dart';

import '../models/citizen_request.dart';
import 'announcements_view.dart';
import 'request_form_view.dart';
import 'survey_view.dart';

/// Un service accessible depuis l'accueil et depuis l'onglet « الخدمات ».
class ServiceEntry {
  final String title;
  final String subtitle; // court : carte de l'accueil
  final String description; // plus détaillé : onglet « الخدمات »
  final String imageAsset;
  final Widget Function() builder;

  const ServiceEntry({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imageAsset,
    required this.builder,
  });

  void open(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => builder()));
  }
}

final ServiceEntry surveyService = ServiceEntry(
  title: 'تقييم الخدمات',
  subtitle: 'شاركنا رأيك',
  description: 'قيّموا جودة الخدمات الإدارية التي استفدتم منها.',
  imageAsset: 'assets/images/home/icon_survey.png',
  builder: () => const SurveyView(),
);

final ServiceEntry announcementsService = ServiceEntry(
  title: 'الإعلانات',
  subtitle: 'آخر المستجدات',
  description: 'تابعوا أخبار الجماعة وإعلاناتها وأشغالها.',
  imageAsset: 'assets/images/home/icon_news.png',
  builder: () => const AnnouncementsView(),
);

final ServiceEntry complaintsService = ServiceEntry(
  title: 'الشكايات',
  subtitle: 'أبلغ عن مشكل',
  description: 'سجّلوا شكاية متعلقة بالخدمات الإدارية.',
  imageAsset: 'assets/images/home/icon_complaint.png',
  builder: () => const RequestFormView(type: RequestType.complaint),
);

final ServiceEntry reportsService = ServiceEntry(
  title: 'التبليغات',
  subtitle: 'مشاكل المدينة',
  description: 'بلّغوا عن مشكل في الطريق أو الإنارة أو النظافة.',
  imageAsset: 'assets/images/home/icon_report.png',
  builder: () => const RequestFormView(type: RequestType.report),
);
