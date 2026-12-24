import 'package:flutter/material.dart';

import '../../services/shared/AppNav.dart';
import '../../theme.dart';

/// Écran de remplacement si « طلباتي » est ouvert dans la version sans stockage.
class MyRequestsView extends StatelessWidget {
  const MyRequestsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('طلباتي'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          _EmptyState(onStart: () => AppNav.tab.value = AppNav.services),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onStart;
  const _EmptyState({required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          const Icon(Icons.assignment_outlined,
              size: 72, color: AppColors.orangeSoft),
          const SizedBox(height: 16),
          const Text('لا توجد طلبات',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text(
            'النسخة الحالية لا تحفظ الطلبات ولا ترسلها.',
            textAlign: TextAlign.center,
            style:
                TextStyle(fontSize: 14.5, height: 1.6, color: AppColors.muted),
          ),
          const SizedBox(height: 20),
          OutlinedButton(
              onPressed: onStart, child: const Text('تسجيل شكاية أو تبليغ')),
        ],
      ),
    );
  }
}
