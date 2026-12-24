/// Règles de validation des formulaires (messages en arabe).
class Validators {
  Validators._();

  // Vérifie uniquement la syntaxe : n'importe quel fournisseur est accepté.
  static final RegExp _email = RegExp(
      r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9\-]+(\.[A-Za-z0-9\-]+)*\.[A-Za-z]{2,}$');

  // Mobile marocain au format national : 06XXXXXXXX ou 07XXXXXXXX.
  static final RegExp _mobile = RegExp(r'^0[67]\d{8}$');

  /// Remplace les chiffres arabes-indiens (٠-٩ et ۰-۹) par des chiffres latins.
  static String normalizeDigits(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      if (rune >= 0x0660 && rune <= 0x0669) {
        buffer.writeCharCode(rune - 0x0660 + 0x30);
      } else if (rune >= 0x06F0 && rune <= 0x06F9) {
        buffer.writeCharCode(rune - 0x06F0 + 0x30);
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString();
  }

  /// Retourne le numéro au format national (0612345678), +212 et 00212 acceptés.
  static String normalizePhone(String input) {
    var n = normalizeDigits(input).replaceAll(RegExp(r'[\s.\-()]'), '');
    if (n.startsWith('+212')) {
      n = '0${n.substring(4)}';
    } else if (n.startsWith('00212')) {
      n = '0${n.substring(5)}';
    }
    return n;
  }

  static String? requiredName(String? value) {
    if ((value ?? '').trim().isEmpty) return 'يرجى إدخال الاسم الكامل.';
    return null;
  }

  static String? phone(String? value) {
    final raw = (value ?? '').trim();
    if (raw.isEmpty) return 'يرجى إدخال رقم الهاتف.';
    if (!_mobile.hasMatch(normalizePhone(raw))) {
      return 'رقم الهاتف غير صحيح. أدخلوا رقماً مغربياً يبدأ بـ 06 أو 07 (مثال: 0612345678).';
    }
    return null;
  }

  static String? email(String? value) {
    final raw = (value ?? '').trim();
    if (raw.isEmpty) return 'يرجى إدخال البريد الإلكتروني.';
    if (!_email.hasMatch(raw)) return 'صيغة البريد الإلكتروني غير صحيحة.';
    return null;
  }

  static String? requiredText(String? value, String message) {
    if ((value ?? '').trim().isEmpty) return message;
    return null;
  }
}
