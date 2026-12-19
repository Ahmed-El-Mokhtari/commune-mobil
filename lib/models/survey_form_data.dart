/// État du formulaire du questionnaire de satisfaction.
class SurveyFormData {
  String name = '';
  String email = '';
  String? age;
  String? sex;
  String? office;
  final Map<int, int> ratings = {}; // index de la question -> note (1 à 5)
  bool? resolved;
  List<String> improvements = [];
  String comment = '';

  /// Format JSON enregistré localement sur l'appareil.
  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'age': age,
        'sex': sex,
        'office': office,
        'ratings': ratings.map((k, v) => MapEntry(k.toString(), v)),
        'resolved': resolved,
        'improvements': improvements,
        'comment': comment,
        'submittedAt': DateTime.now().toUtc().toIso8601String(),
      };
}
