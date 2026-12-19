import 'package:flutter/material.dart';

import '../models/announcement.dart';
import '../theme.dart';

Color announcementColor(AnnouncementCategory c) {
  switch (c) {
    case AnnouncementCategory.news:
      return AppColors.orange;
    case AnnouncementCategory.works:
      return const Color(0xFF2F6FA3);
    case AnnouncementCategory.important:
      return AppColors.error;
  }
}

IconData announcementIcon(AnnouncementCategory c) {
  switch (c) {
    case AnnouncementCategory.news:
      return Icons.newspaper_rounded;
    case AnnouncementCategory.works:
      return Icons.construction_rounded;
    case AnnouncementCategory.important:
      return Icons.campaign_rounded;
  }
}

/// Petite étiquette colorée (catégorie, type de demande, badge démo…).
class TagChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;
  const TagChip({super.key, required this.label, required this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
          ],
          Text(label, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}
