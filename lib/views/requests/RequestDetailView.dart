import 'dart:io';

import 'package:flutter/material.dart';

import '../../models/requests/citizen_request.dart';
import '../../theme.dart';
import '../../widgets/shared/app_card.dart';
import '../../widgets/shared/tag_chip.dart';
import '../../widgets/shared/ltr_text.dart';
import '../../widgets/requests/request_card.dart';

/// Détails d'une réclamation ou d'un signalement.
class RequestDetailView extends StatelessWidget {
  final CitizenRequest request;
  const RequestDetailView({super.key, required this.request});

  Widget _row(String label, Widget value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 92,
              child: Text(label,
                  style: const TextStyle(fontSize: 14, color: AppColors.muted)),
            ),
            Expanded(child: value),
          ],
        ),
      );

  Widget _value(String text) => Text(text,
      style: const TextStyle(
          fontSize: 15, fontWeight: FontWeight.w600, height: 1.5));

  Widget _attachment() {
    final path = request.attachmentPath;
    if (path == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
              child: Text(
                  request.attachmentIsVideo ? 'فيديو مرفق' : 'صورة مرفقة',
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800)),
            ),
            if (request.attachmentIsVideo)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.orangeLt,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.videocam_rounded, color: AppColors.orange),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(path.split(RegExp(r'[\\/]')).last,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ],
                ),
              )
            else
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(path),
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('تعذر عرض الصورة.',
                        style: TextStyle(color: AppColors.muted)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = request;
    return Scaffold(
      appBar: buildAppBar('تفاصيل ال${r.type.label}'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    TagChip(
                        label: r.type.label,
                        color: requestColor(r.type),
                        icon: requestIcon(r.type)),
                    const Spacer(),
                    LtrText(r.id,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w800)),
                  ],
                ),
                const SizedBox(height: 14),
                Text(r.category,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        height: 1.4)),
                const SizedBox(height: 12),
                const RequestStatusChip(),
                const Divider(height: 28),
                _row('الاسم الكامل', _value(r.fullName)),
                _row(
                    'رقم الهاتف',
                    LtrText(r.phone,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600))),
              ],
            ),
          ),
          const SizedBox(height: 14),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    r.type == RequestType.complaint
                        ? 'وصف الشكاية'
                        : 'وصف المشكل',
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: Text(r.description,
                      style: const TextStyle(fontSize: 15.5, height: 1.8)),
                ),
              ],
            ),
          ),
          if (r.hasCoordinates || r.hasAddress) ...[
            const SizedBox(height: 14),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.location_on_rounded, color: AppColors.success),
                      SizedBox(width: 8),
                      Text('الموقع',
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (r.hasAddress) _row('العنوان', _value(r.address!)),
                  if (r.hasCoordinates)
                    _row(
                      'الإحداثيات',
                      LtrText(
                          '${r.latitude!.toStringAsFixed(5)}, ${r.longitude!.toStringAsFixed(5)}',
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600)),
                    ),
                ],
              ),
            ),
          ],
          _attachment(),
        ],
      ),
    );
  }
}
