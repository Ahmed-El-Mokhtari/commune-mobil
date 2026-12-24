enum RequestType { complaint, report }

extension RequestTypeInfo on RequestType {
  /// شكاية ou تبليغ
  String get label => this == RequestType.complaint ? 'شكاية' : 'تبليغ';
}

/// Données d'une réclamation ou d'un signalement.
class CitizenRequest {
  static const String statusLabel = 'تم التسجيل';

  final String id;
  final RequestType type;
  final String category;
  final String fullName;
  final String phone;
  final String description;
  final DateTime createdAt;
  final String? attachmentPath;
  final bool attachmentIsVideo;
  final double? latitude;
  final double? longitude;
  final String? address;

  const CitizenRequest({
    required this.id,
    required this.type,
    required this.category,
    required this.fullName,
    required this.phone,
    required this.description,
    required this.createdAt,
    this.attachmentPath,
    this.attachmentIsVideo = false,
    this.latitude,
    this.longitude,
    this.address,
  });

  bool get hasCoordinates => latitude != null && longitude != null;
  bool get hasAddress => (address ?? '').trim().isNotEmpty;
}
