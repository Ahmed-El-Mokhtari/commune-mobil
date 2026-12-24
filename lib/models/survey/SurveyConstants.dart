/// Données statiques du formulaire (reprises telles quelles de index.html).
class Choice {
  final String value;
  final String label;
  const Choice(this.value, this.label);
}

class Office {
  final String name;
  final String icon;
  const Office(this.name, this.icon);
}

class SurveyConstants {
  static const stepLabels = [
    'التسجيل',
    'الديموغرافية',
    'المكتب',
    'التقييم',
    'المتابعة',
    'الملاحظات',
    'الإرسال'
  ];

  static const offices = [
    Office('مكتب الحالة المدنية لمحل العثور على المولود', '🪪'),
    Office('مكتب الحالة المدنية لمحل ولادة المصرح به', '👶'),
    Office('مكتب الرخص الاقتصادية والشرطة الإدارية', '🏪'),
    Office('مكتب تتبع المنازعات الإدارية والقضائية', '⚖️'),
    Office('مكتب الميزانية والمحاسبة', '💰'),
    Office('مكتب الدراسات وتتبع الأشغال', '🏗️'),
    Office('مكتب تدبير الممتلكات والمرافق العمومية الجماعية', '🏛️'),
  ];

  static const questions = [
    'ما مدى رضاكم عن وقت الانتظار؟',
    'ما مدى رضاكم عن الاستقبال؟',
    'هل قدم الموظفون لكم المعلومات الكافية؟',
    'ما مدى وضوح الإجراءات المطلوبة؟',
    'ما مدى نظافة وتنظيم المرفق؟',
    'ما مدى سهولة الحصول على الخدمة؟',
    'كيف تقيّمون الخدمات الرقمية المتاحة؟',
    'ما تقييمكم العام لهذه الخدمة؟',
  ];

  static const starLabels = ['ضعيف جداً', 'ضعيف', 'متوسط', 'جيد', 'ممتاز'];

  static const ageOptions = [
    Choice('under18', 'أقل من 18 سنة'),
    Choice('18-25', '18 – 25'),
    Choice('26-35', '26 – 35'),
    Choice('36-45', '36 – 45'),
    Choice('46-55', '46 – 55'),
    Choice('56-65', '56 – 65'),
    Choice('over65', 'أكثر من 65 سنة'),
  ];

  static const improvements = [
    Choice('تقليص أوقات الانتظار', 'تقليص أوقات الانتظار'),
    Choice('تعزيز المشاركة المواطنة', 'تعزيز المشاركة المواطنة'),
    Choice(
        'تعزيز القدرات الرقمية', 'تعزيز القدرات الرقمية للمواطنين والموظفين'),
    Choice('تحسين الاستقبال والتوجيه', 'تحسين خدمة الاستقبال والتوجيه'),
  ];

  /// Valeur enregistrée quand "Autre" est coché.
  static const otherValue = 'أخرى';
}
