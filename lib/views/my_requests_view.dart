import 'package:flutter/material.dart';

import '../models/citizen_request.dart';
import '../services/app_nav.dart';
import '../services/local_storage_service.dart';
import '../theme.dart';
import '../widgets/request_card.dart';
import 'request_detail_view.dart';

/// Onglet « طلباتي » : réclamations et signalements enregistrés sur cet appareil.
class MyRequestsView extends StatefulWidget {
  const MyRequestsView({super.key});

  @override
  State<MyRequestsView> createState() => _MyRequestsViewState();
}

class _MyRequestsViewState extends State<MyRequestsView> {
  final _storage = LocalStorageService.instance;
  List<CitizenRequest>? _items;

  @override
  void initState() {
    super.initState();
    _load();
    _storage.revision.addListener(_load);
  }

  @override
  void dispose() {
    _storage.revision.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    final items = await _storage.loadRequests();
    if (mounted) setState(() => _items = items);
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    return Scaffold(
      appBar: buildAppBar('طلباتي'),
      body: items == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                if (items.isEmpty)
                  _EmptyState(onStart: () => AppNav.tab.value = AppNav.services)
                else
                  for (final r in items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: RequestCard(
                        request: r,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(builder: (_) => RequestDetailView(request: r)),
                        ),
                      ),
                    ),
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
          const Icon(Icons.assignment_outlined, size: 72, color: AppColors.orangeSoft),
          const SizedBox(height: 16),
          const Text('لا توجد طلبات محفوظة بعد',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text(
            'ستظهر هنا الشكايات والتبليغات التي تسجلونها.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.5, height: 1.6, color: AppColors.muted),
          ),
          const SizedBox(height: 20),
          OutlinedButton(onPressed: onStart, child: const Text('تسجيل شكاية أو تبليغ')),
        ],
      ),
    );
  }
}
