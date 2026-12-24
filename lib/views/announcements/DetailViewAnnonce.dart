import 'package:flutter/material.dart';

import '../../models/announcements/Annonce-CardHead.dart';
import '../../theme.dart';
import '../../services/shared/DateFormate.dart';
import '../../widgets/announcements/AnnonceCard.dart';
import '../../widgets/shared/tag_chip.dart';
import '../../widgets/announcements/AnnonceStyle.dart';

/// Détails d'une annonce : image, titre, date, catégorie et description complète.
class AnnouncementDetailView extends StatelessWidget {
  final Announcement announcement;
  const AnnouncementDetailView({super.key, required this.announcement});

  @override
  Widget build(BuildContext context) {
    final a = announcement;
    return Scaffold(
      appBar: buildAppBar('تفاصيل الإعلان'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          AnnouncementImage(announcement: a, height: 220),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    TagChip(
                      label: a.category.label,
                      color: announcementColor(a.category),
                      icon: announcementIcon(a.category),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(a.title,
                    style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                        height: 1.45)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded,
                        size: 16, color: AppColors.muted),
                    const SizedBox(width: 6),
                    Text(formatDate(a.date),
                        style: const TextStyle(
                            fontSize: 14, color: AppColors.muted)),
                  ],
                ),
                const Divider(height: 32),
                Text(a.content,
                    style: const TextStyle(fontSize: 16.5, height: 1.9)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
