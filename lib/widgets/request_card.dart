import 'package:flutter/material.dart';

import '../models/citizen_request.dart';
import '../theme.dart';
import '../utils/format.dart';
import 'app_card.dart';
import 'category_chip.dart';
import 'ltr_text.dart';

Color requestColor(RequestType t) => t == RequestType.complaint ? AppColors.orange : AppColors.success;

IconData requestIcon(RequestType t) =>
    t == RequestType.complaint ? Icons.feedback_rounded : Icons.location_on_rounded;

/// Statut de la demande.
class RequestStatusChip extends StatelessWidget {
  const RequestStatusChip({super.key});

  @override
  Widget build(BuildContext context) => const TagChip(
        label: CitizenRequest.statusLabel,
        color: AppColors.success,
        icon: Icons.check_circle_rounded,
      );
}

class RequestCard extends StatelessWidget {
  final CitizenRequest request;
  final VoidCallback onTap;
  const RequestCard({super.key, required this.request, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final r = request;
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TagChip(label: r.type.label, color: requestColor(r.type), icon: requestIcon(r.type)),
              const Spacer(),
              LtrText(r.id, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.muted)),
            ],
          ),
          const SizedBox(height: 12),
          Text(r.category, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(
            r.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14.5, height: 1.6, color: AppColors.muted),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.calendar_today_rounded, size: 14, color: AppColors.muted),
                  const SizedBox(width: 6),
                  Text(formatDate(r.createdAt), style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                ],
              ),
              const RequestStatusChip(),
            ],
          ),
        ],
      ),
    );
  }
}
