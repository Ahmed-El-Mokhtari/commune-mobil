import 'package:flutter/material.dart';

import '../../models/announcements/Annonce-TextMain.dart';
import '../../models/announcements/Annonce-CardHead.dart';
import '../../theme.dart';
import '../../widgets/announcements/AnnonceCard.dart';
import 'DetailViewAnnonce.dart';

/// Liste des annonces de la Commune, filtrable par catégorie.
class AnnouncementsView extends StatefulWidget {
  const AnnouncementsView({super.key});

  @override
  State<AnnouncementsView> createState() => _AnnouncementsViewState();
}

class _AnnouncementsViewState extends State<AnnouncementsView> {
  AnnouncementCategory? _filter;

  Widget _chip(String label, AnnouncementCategory? value) {
    final sel = _filter == value;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: sel,
        onSelected: (_) => setState(() => _filter = value),
        showCheckmark: false,
        selectedColor: AppColors.orange,
        backgroundColor: Colors.white,
        side: BorderSide(color: sel ? AppColors.orange : AppColors.border),
        labelStyle: TextStyle(
          fontFamily: kFontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: sel ? Colors.white : AppColors.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = announcementsData
        .where((a) => _filter == null || a.category == _filter)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    return Scaffold(
      appBar: buildAppBar('الإعلانات'),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              children: [
                _chip('الكل', null),
                for (final c in AnnouncementCategory.values) _chip(c.label, c),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text('لا توجد إعلانات في هذه الفئة حالياً.',
                        style: TextStyle(fontSize: 15, color: AppColors.muted)),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, i) => AnnouncementCard(
                      announcement: items[i],
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              AnnouncementDetailView(announcement: items[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
