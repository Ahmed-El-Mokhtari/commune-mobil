import '../models/citizen_request.dart';

/// Catégories proposées dans les formulaires.
class RequestCategories {
  RequestCategories._();

  static const complaint = [
    'التأخر في معالجة الملفات',
    'المعاملات الإدارية',
    'الاستقبال والتوجيه',
    'جودة الخدمات الإدارية',
    'أخرى',
  ];

  static const report = [
    'حفر في الطريق',
    'أغطية البالوعات المتضررة',
    'الإنارة العمومية المعطلة',
    'تراكم النفايات',
    'تسرب المياه',
    'تجهيزات عمومية متضررة',
    'أخرى',
  ];

  static List<String> of(RequestType type) =>
      type == RequestType.complaint ? complaint : report;
}
