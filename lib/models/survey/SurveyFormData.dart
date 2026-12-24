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
}
