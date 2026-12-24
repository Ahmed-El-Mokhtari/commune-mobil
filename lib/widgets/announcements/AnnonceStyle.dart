import 'package:flutter/material.dart';

import '../../theme.dart';
import '../../models/announcements/Annonce-CardHead.dart';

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
