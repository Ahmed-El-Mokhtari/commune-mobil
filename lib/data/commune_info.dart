/// ─────────────────────────────────────────────────────────────
/// INFORMATIONS DE LA PAGE « الجماعة »
///
/// Contenus fictifs et cohérents pour la démonstration. Pour les remplacer
/// par les textes officiels, modifier simplement les valeurs ci-dessous
/// (une valeur `null` ou une liste vide affiche un emplacement neutre).
/// ─────────────────────────────────────────────────────────────
class CommuneInfo {
  CommuneInfo._();

  static const String? presentation =
      'جماعة بركان وحدة ترابية لامركزية تتمتع بالشخصية المعنوية والاستقلال المالي، '
      'تسهر على تدبير الشؤون المحلية وتقديم خدمات القرب للمواطنين، '
      'في إطار التنمية المستدامة وتحسين جودة العيش بالمدينة.';

  static const String? about =
      'تعمل الجماعة على تحديث الإدارة وتبسيط المساطر وتقريب الخدمات من المرتفقين، '
      'مع إشراك المواطنين في تقييم الخدمات والتبليغ عن الاختلالات، '
      'من خلال منصتها الرقمية: «معاً من أجل مدينة أفضل».';

  static const String? geographicLocation =
      'تقع مدينة بركان بجهة الشرق شمال شرق المملكة المغربية، '
      'وتشتهر بزراعة الحوامض، وهو ما يعكسه شعار الجماعة.';

  static const List<String> competences = [
    'التنمية الاقتصادية والاجتماعية والثقافية للمدينة',
    'النظافة وتدبير النفايات المنزلية',
    'الإنارة العمومية وصيانة الطرق والمسالك الجماعية',
    'التعمير ورخص البناء والتجزئة',
    'تنظيم السير والجولان والنقل الحضري',
    'تدبير الأسواق والمرافق العمومية الجماعية',
    'حفظ الصحة والنظافة العامة',
    'الحالة المدنية وتصحيح الإمضاء ومطابقة النسخ',
  ];

  static const List<String> facilities = [
    'مقر الجماعة ومكاتب الحالة المدنية',
    'الأسواق الجماعية',
    'المسالك والحدائق العمومية',
    'المركبات الثقافية والرياضية',
    'المجازر والمرافق الصحية',
    'المقابر الجماعية',
  ];

  static const String? council =
      'يتولى المجلس الجماعي تدبير شؤون الجماعة من خلال دورات عادية واستثنائية '
      'تُعقد بشكل علني، وتنبثق عنه لجان دائمة تهتم بالميزانية والشؤون المالية، '
      'والتعمير وإعداد التراب، والشؤون الاجتماعية والثقافية والرياضية.';

  static const String? phone = '......';
  static const String? workingHours =
      'من الاثنين إلى الجمعة: 08:30 – 16:30\nالسبت والأحد: مغلق';

  static const String email = 'communedeberkane@gmail.com';
  static const String address = 'طريق وجدة، بركان';
  static const String mapUrl =
      'https://www.google.com/maps/place/Berkane/@34.9281295,-2.3227898,13z';

  static const List<SocialLink> socialLinks = [
    SocialLink('YouTube', 'https://www.youtube.com/@communeberkane8727'),
    SocialLink('X', 'https://x.com/berkanecommune'),
    SocialLink('Instagram', 'https://www.instagram.com/commune_berkane'),
    SocialLink('Facebook', 'https://www.facebook.com/commune.B'),
  ];
}

class SocialLink {
  final String name;
  final String url;
  const SocialLink(this.name, this.url);
}
