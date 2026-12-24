import 'package:geolocator/geolocator.dart';

class LocationResult {
  final double? latitude;
  final double? longitude;
  final String? error;

  const LocationResult.success(double this.latitude, double this.longitude)
      : error = null;
  const LocationResult.failure(String this.error)
      : latitude = null,
        longitude = null;

  bool get ok => error == null;
}

/// Position GPS de l'appareil (aucune donnée envoyée à un serveur).
class LocationService {
  Future<LocationResult> getCurrentLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return const LocationResult.failure(
            'خدمة تحديد الموقع (GPS) متوقفة. فعّلوها من إعدادات الهاتف أو أدخلوا العنوان يدوياً.');
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        return const LocationResult.failure(
            'تم رفض إذن الموقع. يمكنكم إدخال العنوان يدوياً.');
      }
      if (permission == LocationPermission.deniedForever) {
        return const LocationResult.failure(
            'إذن الموقع مرفوض نهائياً. فعّلوه من إعدادات التطبيق أو أدخلوا العنوان يدوياً.');
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );
      return LocationResult.success(position.latitude, position.longitude);
    } catch (_) {
      return const LocationResult.failure(
          'تعذر تحديد موقعكم حالياً. حاولوا مجدداً أو أدخلوا العنوان يدوياً.');
    }
  }
}
