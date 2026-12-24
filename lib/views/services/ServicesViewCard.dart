import 'package:flutter/material.dart';

import '../../theme.dart';
import '../../widgets/shared/service_card.dart';
import '../../models/services/ServiceContext.dart';

/// Onglet « الخدمات » : tous les services de l'application.
class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  Widget _tile(BuildContext context, ServiceEntry e) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ServiceTile(
          title: e.title,
          description: e.description,
          icon: e.icon,
          onTap: () => e.open(context),
        ),
      );

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 12),
        child: Text(title,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.orangeDk)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('الخدمات'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          _section('الاطلاع والتقييم'),
          _tile(context, surveyService),
          _tile(context, announcementsService),
          _section('الشكايات والتبليغات'),
          _tile(context, complaintsService),
          _tile(context, reportsService),
        ],
      ),
    );
  }
}
