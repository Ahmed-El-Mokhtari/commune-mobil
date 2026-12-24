import 'package:flutter/material.dart';

import '../../theme.dart';
import '../shared/app_card.dart';
import '../shared/ltr_text.dart';

/// Localisation d'un signalement : GPS + correction manuelle de l'adresse.
class LocationPicker extends StatelessWidget {
  final double? latitude;
  final double? longitude;
  final bool locating;
  final String? error;
  final TextEditingController addressController;
  final VoidCallback onLocate;
  final VoidCallback onClear;

  const LocationPicker({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.locating,
    required this.error,
    required this.addressController,
    required this.onLocate,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final hasPosition = latitude != null && longitude != null;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.my_location_rounded, color: AppColors.orange),
              SizedBox(width: 8),
              Text('الموقع الجغرافي',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: locating ? null : onLocate,
              icon: locating
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2.5))
                  : const Icon(Icons.gps_fixed_rounded,
                      color: AppColors.orange),
              label: Text(locating
                  ? 'جاري تحديد الموقع...'
                  : (hasPosition ? 'إعادة تحديد موقعي' : 'تحديد موقعي الحالي')),
            ),
          ),
          if (hasPosition) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.successLt,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_rounded,
                      color: AppColors.success, size: 20),
                  const SizedBox(width: 8),
                  const Text('تم تحديد الموقع:',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: LtrText(
                        '${latitude!.toStringAsFixed(5)}, ${longitude!.toStringAsFixed(5)}',
                        style: const TextStyle(fontSize: 13)),
                  ),
                  TextButton(onPressed: onClear, child: const Text('إزالة')),
                ],
              ),
            ),
          ],
          if (error != null) ...[
            const SizedBox(height: 10),
            Text(error!,
                style: const TextStyle(
                    color: AppColors.error, fontSize: 13.5, height: 1.5)),
          ],
          const SizedBox(height: 14),
          TextField(
            controller: addressController,
            textInputAction: TextInputAction.done,
            decoration: fieldDecoration(
              label: 'العنوان أو وصف المكان (اختياري)',
              hint: 'يمكنكم تصحيح الموقع أو كتابة العنوان يدوياً',
              icon: Icons.edit_location_alt_outlined,
            ),
          ),
        ],
      ),
    );
  }
}
