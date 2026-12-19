enum RequestType { complaint, report }

extension RequestTypeInfo on RequestType {
  /// شكاية ou تبليغ
  String get label => this == RequestType.complaint ? 'شكاية' : 'تبليغ';
}

/// Une réclamation ou un signalement, enregistré uniquement sur l'appareil.
class CitizenRequest {
  /// Statut unique : la demande est enregistrée (pas de faux suivi de traitement).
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

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'category': category,
        'fullName': fullName,
        'phone': phone,
        'description': description,
        'createdAt': createdAt.toIso8601String(),
        'attachmentPath': attachmentPath,
        'attachmentIsVideo': attachmentIsVideo,
        'latitude': latitude,
        'longitude': longitude,
        'address': address,
      };

  factory CitizenRequest.fromJson(Map<String, dynamic> j) {
    String s(dynamic v) => v == null ? '' : v.toString();
    return CitizenRequest(
      id: s(j['id']),
      type: RequestType.values.firstWhere(
        (t) => t.name == j['type'],
        orElse: () => RequestType.complaint,
      ),
      category: s(j['category']),
      fullName: s(j['fullName']),
      phone: s(j['phone']),
      description: s(j['description']),
      createdAt: DateTime.tryParse(s(j['createdAt'])) ?? DateTime.now(),
      attachmentPath: j['attachmentPath'] as String?,
      attachmentIsVideo: j['attachmentIsVideo'] == true,
      latitude: (j['latitude'] as num?)?.toDouble(),
      longitude: (j['longitude'] as num?)?.toDouble(),
      address: j['address'] as String?,
    );
  }
}
