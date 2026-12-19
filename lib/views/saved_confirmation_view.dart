import 'package:flutter/material.dart';

import '../services/app_nav.dart';
import '../theme.dart';
import '../widgets/ltr_text.dart';

/// Écran affiché après un enregistrement local (réclamation, signalement ou questionnaire).
class SavedConfirmationView extends StatelessWidget {
  final String title;
  final String message;
  final String? requestId;
  final bool showMyRequests;

  const SavedConfirmationView({
    super.key,
    required this.title,
    required this.message,
    this.requestId,
    this.showMyRequests = true,
  });

  void _finish(BuildContext context, int tab) {
    AppNav.tab.value = tab;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(color: AppColors.successLt, shape: BoxShape.circle),
                  child: const Icon(Icons.check_rounded, size: 56, color: AppColors.success),
                ),
                const SizedBox(height: 22),
                Text(title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
                if (requestId != null) ...[
                  const SizedBox(height: 10),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('رقم الطلب: ', style: TextStyle(color: AppColors.muted)),
                      LtrText(requestId!, style: const TextStyle(fontWeight: FontWeight.w800)),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                Text(message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15.5, height: 1.8, color: AppColors.text)),
                const SizedBox(height: 30),
                if (showMyRequests) ...[
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => _finish(context, AppNav.myRequests),
                      child: const Text('عرض طلباتي'),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                SizedBox(
                  width: double.infinity,
                  child: showMyRequests
                      ? OutlinedButton(
                          onPressed: () => _finish(context, AppNav.home),
                          child: const Text('العودة إلى الرئيسية'),
                        )
                      : FilledButton(
                          onPressed: () => _finish(context, AppNav.home),
                          child: const Text('العودة إلى الرئيسية'),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
