import 'package:flutter/material.dart';

import '../../models/survey/SurveyConstants.dart';
import '../../models/survey/SurveyFormData.dart';
import '../../theme.dart';
import '../shared/app_card.dart';
import '../shared/ltr_text.dart';
import 'stars_row.dart';

// ───────────── éléments communs ─────────────

class StepTitle extends StatelessWidget {
  final String text;
  final String? subtitle;
  const StepTitle(this.text, {super.key, this.subtitle});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text,
                  style: const TextStyle(
                      fontSize: 21, fontWeight: FontWeight.w800, height: 1.4)),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(subtitle!,
                    style: const TextStyle(
                        fontSize: 14, color: AppColors.muted, height: 1.5)),
              ],
            ],
          ),
        ),
      );
}

class ErrorText extends StatelessWidget {
  final String? text;
  const ErrorText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    if (text == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded,
              size: 18, color: AppColors.error),
          const SizedBox(width: 6),
          Expanded(
              child: Text(text!,
                  style:
                      const TextStyle(fontSize: 13.5, color: AppColors.error))),
        ],
      ),
    );
  }
}

/// Ligne sélectionnable : pastille ronde (choix unique) ou carrée (choix multiples).
class ChoiceTile extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? icon;
  final bool multi;

  const ChoiceTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.multi = false,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);
    final indicator = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: multi ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: multi ? BorderRadius.circular(7) : null,
        color: selected ? AppColors.orange : Colors.transparent,
        border: Border.all(
            color: selected ? AppColors.orange : const Color(0xFFC9BBAA),
            width: 2),
      ),
      child: selected
          ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
          : null,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? AppColors.orangeLt : Colors.white,
          borderRadius: radius,
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: radius,
                border: Border.all(
                  color: selected ? AppColors.orange : AppColors.border,
                  width: selected ? 2 : 1.2,
                ),
              ),
              child: Row(
                children: [
                  indicator,
                  const SizedBox(width: 12),
                  if (icon != null) ...[
                    Text(icon!, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.45,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────── Étape 0 : nom + e-mail ─────────────

class RegisterStep extends StatelessWidget {
  final TextEditingController nameCtrl, emailCtrl;
  final String? nameError, emailError;
  final VoidCallback onSubmit;

  const RegisterStep({
    super.key,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.nameError,
    required this.emailError,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepTitle(
          'مرحباً بكم في تقييم تجربتكم',
          subtitle:
              'نقدّر وقتكم. ملاحظاتكم الصادقة تساعدنا على تحسين خدماتنا باستمرار.',
        ),
        const SizedBox(height: 4),
        TextField(
          controller: nameCtrl,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          decoration: fieldDecoration(
            label: 'الاسم الكامل *',
            icon: Icons.person_outline_rounded,
            errorText: nameError,
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: emailCtrl,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.left,
          onSubmitted: (_) => onSubmit(),
          decoration: fieldDecoration(
            label: 'البريد الإلكتروني *',
            hint: 'example@email.com',
            icon: Icons.mail_outline_rounded,
            errorText: emailError,
          ),
        ),
      ],
    );
  }
}

// ───────────── Étape 1 : sexe + âge ─────────────

class DemographicsStep extends StatelessWidget {
  final String? sex, age;
  final ValueChanged<String> onSex, onAge;
  final String? error;

  const DemographicsStep({
    super.key,
    required this.sex,
    required this.age,
    required this.onSex,
    required this.onAge,
    required this.error,
  });

  Widget _genderButton(String value, String label, IconData icon) {
    final sel = sex == value;
    return Expanded(
      child: Semantics(
        button: true,
        selected: sel,
        child: GestureDetector(
          onTap: () => onSex(value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: 64,
            decoration: BoxDecoration(
              color: sel ? AppColors.orangeLt : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: sel ? AppColors.orange : AppColors.border,
                  width: sel ? 2 : 1.2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon,
                    size: 28, color: sel ? AppColors.orange : AppColors.muted),
                const SizedBox(width: 8),
                Text(label,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: sel ? AppColors.orangeDk : AppColors.text)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const heading = TextStyle(
        fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepTitle('معلومات ديموغرافية'),
        const Text('الجنس', style: heading),
        const SizedBox(height: 10),
        Row(children: [
          _genderButton('male', 'رجل', Icons.man_rounded),
          const SizedBox(width: 12),
          _genderButton('female', 'امرأة', Icons.woman_rounded),
        ]),
        const SizedBox(height: 24),
        const Text('الفئة العمرية', style: heading),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final o in SurveyConstants.ageOptions)
              ChoiceChip(
                label: Text(o.label),
                selected: age == o.value,
                onSelected: (_) => onAge(o.value),
                showCheckmark: false,
                selectedColor: AppColors.orange,
                backgroundColor: Colors.white,
                side: BorderSide(
                    color:
                        age == o.value ? AppColors.orange : AppColors.border),
                labelStyle: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: age == o.value ? Colors.white : AppColors.text,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              ),
          ],
        ),
        ErrorText(error),
      ],
    );
  }
}

// ───────────── Étape 2 : service communal ─────────────

class OfficeStep extends StatelessWidget {
  final String? office;
  final ValueChanged<String> onSelect;
  final String? error;
  const OfficeStep(
      {super.key,
      required this.office,
      required this.onSelect,
      required this.error});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepTitle('اختر المكتب المعني بالخدمة'),
        for (final o in SurveyConstants.offices)
          ChoiceTile(
            label: o.name,
            icon: o.icon,
            selected: office == o.name,
            onTap: () => onSelect(o.name),
          ),
        ErrorText(error),
      ],
    );
  }
}

// ───────────── Étape 3 : questions en étoiles (une par une) ─────────────

class RatingStep extends StatelessWidget {
  final int question;
  final int? rating;
  final ValueChanged<int> onRate;
  final String? error;

  const RatingStep(
      {super.key,
      required this.question,
      required this.rating,
      required this.onRate,
      required this.error});

  @override
  Widget build(BuildContext context) {
    final total = SurveyConstants.questions.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('السؤال ${question + 1} من $total',
                  style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.orange)),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (question + 1) / total,
                  minHeight: 6,
                  color: AppColors.orange,
                  backgroundColor: AppColors.orangeLt,
                ),
              ),
              const SizedBox(height: 24),
              Text(SurveyConstants.questions[question],
                  style: const TextStyle(
                      fontSize: 19, fontWeight: FontWeight.w800, height: 1.6)),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  final v = i + 1;
                  final on = rating != null && v <= rating!;
                  return Semantics(
                    label: SurveyConstants.starLabels[i],
                    button: true,
                    selected: rating == v,
                    child: GestureDetector(
                      onTap: () => onRate(v),
                      child: AnimatedScale(
                        scale: on ? 1.1 : 1.0,
                        duration: const Duration(milliseconds: 150),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Icon(Icons.star_rounded,
                              size: 50,
                              color: on ? AppColors.star : AppColors.starOff),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: Text(
                  rating != null
                      ? SurveyConstants.starLabels[rating! - 1]
                      : 'اضغطوا على نجمة لاختيار تقييمكم',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: rating != null ? 17 : 13.5,
                    fontWeight:
                        rating != null ? FontWeight.w800 : FontWeight.w500,
                    color:
                        rating != null ? AppColors.orangeDk : AppColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ),
        ErrorText(error),
      ],
    );
  }
}

// ───────────── Étape 4 : le problème a-t-il été résolu ? ─────────────

class ResolvedStep extends StatelessWidget {
  final bool? resolved;
  final ValueChanged<bool> onSelect;
  final String? error;
  const ResolvedStep(
      {super.key,
      required this.resolved,
      required this.onSelect,
      required this.error});

  Widget _option(
      bool value, IconData icon, String label, Color color, Color bg) {
    final sel = resolved == value;
    return Expanded(
      child: Semantics(
        button: true,
        selected: sel,
        child: GestureDetector(
          onTap: () => onSelect(value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(vertical: 26),
            decoration: BoxDecoration(
              color: sel ? bg : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                  color: sel ? color : AppColors.border,
                  width: sel ? 2.5 : 1.2),
            ),
            child: Column(children: [
              Icon(icon, size: 44, color: sel ? color : AppColors.muted),
              const SizedBox(height: 8),
              Text(label,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: sel ? color : AppColors.text)),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepTitle('هل تم حل مشكلتكم؟'),
        Row(children: [
          _option(true, Icons.check_circle_rounded, 'نعم', AppColors.success,
              AppColors.successLt),
          const SizedBox(width: 14),
          _option(false, Icons.cancel_rounded, 'لا', AppColors.error,
              AppColors.errorLt),
        ]),
        ErrorText(error),
      ],
    );
  }
}

// ───────────── Étape 5 : propositions d'amélioration ─────────────

class ImprovementsStep extends StatelessWidget {
  final Set<String> selected;
  final bool other;
  final TextEditingController commentCtrl;
  final ValueChanged<String> onToggle;
  final ValueChanged<bool> onOther;
  final String? error;

  const ImprovementsStep({
    super.key,
    required this.selected,
    required this.other,
    required this.commentCtrl,
    required this.onToggle,
    required this.onOther,
    required this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepTitle('ما الذي يمكن تحسينه؟',
            subtitle: 'يمكنكم اختيار أكثر من اقتراح.'),
        for (final c in SurveyConstants.improvements)
          ChoiceTile(
            label: c.label,
            multi: true,
            selected: selected.contains(c.value),
            onTap: () => onToggle(c.value),
          ),
        ChoiceTile(
          label: 'أخرى (أضف ملاحظتك)',
          multi: true,
          selected: other,
          onTap: () => onOther(!other),
        ),
        if (other)
          TextField(
            controller: commentCtrl,
            minLines: 4,
            maxLines: 8,
            textInputAction: TextInputAction.newline,
            decoration: fieldDecoration(
              label: 'ملاحظاتكم (اختياري)',
              hint: 'اكتبوا ملاحظاتكم هنا...',
              alignLabelWithHint: true,
            ),
          ),
        ErrorText(error),
      ],
    );
  }
}

// ───────────── Étape 6 : récapitulatif et validation finale ─────────────

class SummaryStep extends StatelessWidget {
  final SurveyFormData data;
  final VoidCallback onComplete;

  const SummaryStep({super.key, required this.data, required this.onComplete});

  String get _ageLabel {
    for (final c in SurveyConstants.ageOptions) {
      if (c.value == data.age) return c.label;
    }
    return data.age ?? '';
  }

  String get _improvementsText {
    final labels = <String>[];
    for (final v in data.improvements) {
      var label = v;
      for (final c in SurveyConstants.improvements) {
        if (c.value == v) label = c.label;
      }
      labels.add(label);
    }
    return labels.join('، ');
  }

  Widget _row(String label, Widget value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 96,
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 13.5, color: AppColors.muted, height: 1.5)),
            ),
            Expanded(child: value),
          ],
        ),
      );

  Widget _text(String t) => Text(t,
      style: const TextStyle(
          fontSize: 14.5, fontWeight: FontWeight.w600, height: 1.5));

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepTitle('مراجعة إجاباتكم',
            subtitle: 'تأكدوا من إجاباتكم قبل الإكمال.'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _row('الاسم', _text(data.name)),
              _row(
                  'البريد',
                  LtrText(data.email,
                      style: const TextStyle(
                          fontSize: 14.5, fontWeight: FontWeight.w600))),
              _row('الجنس', _text(data.sex == 'male' ? 'رجل' : 'امرأة')),
              _row('الفئة العمرية', _text(_ageLabel)),
              _row('المكتب', _text(data.office ?? '')),
              _row('هل حُلت المشكلة؟',
                  _text(data.resolved == true ? 'نعم' : 'لا')),
              _row('الاقتراحات', _text(_improvementsText)),
              if (data.comment.isNotEmpty)
                _row('الملاحظات', _text(data.comment)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('التقييمات',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              for (var i = 0; i < SurveyConstants.questions.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(SurveyConstants.questions[i],
                            style:
                                const TextStyle(fontSize: 13.5, height: 1.5)),
                      ),
                      const SizedBox(width: 10),
                      StarsRow(data.ratings[i] ?? 0, size: 17),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: onComplete,
            icon: const Icon(Icons.check_rounded),
            label: const Text('إكمال الاستبيان'),
          ),
        ),
      ],
    );
  }
}
