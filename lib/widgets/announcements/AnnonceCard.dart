import 'package:flutter/material.dart';

import '../../models/announcements/Annonce-CardHead.dart';
import '../../theme.dart';
import '../../services/shared/DateFormate.dart';
import '../shared/app_card.dart';
import '../shared/tag_chip.dart';
import 'AnnonceStyle.dart';

/// Image d'une annonce (retourne un widget vide si l'image est absente ou introuvable).
class AnnouncementImage extends StatelessWidget {
  final Announcement announcement;
  final double height;
  const AnnouncementImage(
      {super.key, required this.announcement, required this.height});

  @override
  Widget build(BuildContext context) {
    final asset = announcement.imageAsset;
    if (asset == null) return const SizedBox.shrink();
    return Image.asset(
      asset,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
    );
  }
}

class AnnouncementCard extends StatelessWidget {
  final Announcement announcement;
  final VoidCallback onTap;
  const AnnouncementCard(
      {super.key, required this.announcement, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final a = announcement;
    return AppCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnnouncementImage(announcement: a, height: 150),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    TagChip(
                      label: a.category.label,
                      color: announcementColor(a.category),
                      icon: announcementIcon(a.category),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(a.title,
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        height: 1.4)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded,
                        size: 14, color: AppColors.muted),
                    const SizedBox(width: 6),
                    Text(formatDate(a.date),
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.muted)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  a.summary,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 14.5, height: 1.6, color: AppColors.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
