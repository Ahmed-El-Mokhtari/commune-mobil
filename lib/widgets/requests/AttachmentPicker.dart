import 'dart:io';

import 'package:flutter/material.dart';

import '../../services/requests/AttachmentService.dart';
import '../../theme.dart';

/// Pièce jointe facultative (photo ou vidéo).
class AttachmentPicker extends StatelessWidget {
  final PickedAttachment? value;
  final ValueChanged<AttachmentSource> onPick;
  final VoidCallback onRemove;

  const AttachmentPicker(
      {super.key,
      required this.value,
      required this.onPick,
      required this.onRemove});

  Future<void> _chooseSource(BuildContext context) async {
    final source = await showModalBottomSheet<AttachmentSource>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_rounded,
                  color: AppColors.orange),
              title: const Text('التقاط صورة'),
              onTap: () =>
                  Navigator.of(sheetContext).pop(AttachmentSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_rounded,
                  color: AppColors.orange),
              title: const Text('اختيار صورة من المعرض'),
              onTap: () =>
                  Navigator.of(sheetContext).pop(AttachmentSource.gallery),
            ),
            ListTile(
              leading:
                  const Icon(Icons.videocam_rounded, color: AppColors.orange),
              title: const Text('اختيار فيديو من المعرض'),
              onTap: () =>
                  Navigator.of(sheetContext).pop(AttachmentSource.video),
            ),
          ],
        ),
      ),
    );
    if (source != null) onPick(source);
  }

  @override
  Widget build(BuildContext context) {
    final file = value;
    if (file == null) {
      return OutlinedButton.icon(
        onPressed: () => _chooseSource(context),
        icon: const Icon(Icons.attach_file_rounded, color: AppColors.orange),
        label: const Text('إرفاق صورة أو فيديو (اختياري)'),
        style: OutlinedButton.styleFrom(backgroundColor: Colors.white),
      );
    }
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 64,
              height: 64,
              child: file.isVideo
                  ? const ColoredBox(
                      color: AppColors.orangeLt,
                      child: Icon(Icons.videocam_rounded,
                          color: AppColors.orange, size: 30),
                    )
                  : Image.file(
                      File(file.path),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const ColoredBox(
                        color: AppColors.orangeLt,
                        child: Icon(Icons.image_rounded,
                            color: AppColors.orange, size: 30),
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(file.isVideo ? 'فيديو مرفق' : 'صورة مرفقة',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 2),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(File(file.path).uri.pathSegments.last,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.muted)),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'إزالة المرفق',
            onPressed: onRemove,
            icon: const Icon(Icons.close_rounded, color: AppColors.error),
          ),
        ],
      ),
    );
  }
}
