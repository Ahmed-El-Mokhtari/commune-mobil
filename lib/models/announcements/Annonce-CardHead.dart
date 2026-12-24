enum AnnouncementCategory { news, works, important }

extension AnnouncementCategoryInfo on AnnouncementCategory {
  String get label {
    switch (this) {
      case AnnouncementCategory.news:
        return 'أخبار ومستجدات';
      case AnnouncementCategory.works:
        return 'أشغال وصيانة';
      case AnnouncementCategory.important:
        return 'إعلانات هامة';
    }
  }
}

class Announcement {
  final String id;
  final String title;
  final DateTime date;
  final AnnouncementCategory category;

  /// Description courte affichée dans la liste.
  final String summary;

  /// Description complète affichée dans la page de détails.
  final String content;

  /// Chemin d'une image dans les assets (ex. 'assets/images/annonces/travaux.jpg'). Facultatif.
  final String? imageAsset;

  const Announcement({
    required this.id,
    required this.title,
    required this.date,
    required this.category,
    required this.summary,
    required this.content,
    this.imageAsset,
  });
}
