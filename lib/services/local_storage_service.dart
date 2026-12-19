import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/citizen_request.dart';

/// Stockage local (SharedPreferences). Aucune donnée n'est envoyée sur Internet.
class LocalStorageService {
  LocalStorageService._();
  static final LocalStorageService instance = LocalStorageService._();

  static const _requestsKey = 'citizen_requests';
  static const _counterKey = 'citizen_request_counter';
  static const _surveysKey = 'survey_responses';

  /// Incrémenté après chaque enregistrement : les écrans l'écoutent pour se rafraîchir.
  final ValueNotifier<int> revision = ValueNotifier<int>(0);

  Future<List<CitizenRequest>> loadRequests() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_requestsKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      final items = list.whereType<Map<String, dynamic>>().map(CitizenRequest.fromJson).toList();
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    } catch (_) {
      return [];
    }
  }

  /// Identifiant local lisible : CMP-0001 (شكاية) ou RPT-0002 (تبليغ).
  Future<String> reserveId(RequestType type) async {
    final prefs = await SharedPreferences.getInstance();
    final n = (prefs.getInt(_counterKey) ?? 0) + 1;
    await prefs.setInt(_counterKey, n);
    final prefix = type == RequestType.complaint ? 'CMP' : 'RPT';
    return '$prefix-${n.toString().padLeft(4, '0')}';
  }

  Future<void> saveRequest(CitizenRequest request) async {
    final prefs = await SharedPreferences.getInstance();
    final all = await _readList(prefs, _requestsKey);
    all.add(request.toJson());
    await prefs.setString(_requestsKey, jsonEncode(all));
    revision.value++;
  }

  /// Réponses du questionnaire (non affichées dans « طلباتي »).
  Future<void> saveSurvey(Map<String, dynamic> response) async {
    final prefs = await SharedPreferences.getInstance();
    final all = await _readList(prefs, _surveysKey);
    all.add(response);
    await prefs.setString(_surveysKey, jsonEncode(all));
  }

  Future<List<dynamic>> _readList(SharedPreferences prefs, String key) async {
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return <dynamic>[];
    try {
      return List<dynamic>.from(jsonDecode(raw) as List<dynamic>);
    } catch (_) {
      return <dynamic>[];
    }
  }
}
