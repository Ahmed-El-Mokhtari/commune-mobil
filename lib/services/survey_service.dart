import '../models/survey_form_data.dart';
import 'local_storage_service.dart';

/// Enregistre les réponses du questionnaire sur l'appareil (pas de serveur).
class SurveyService {
  Future<void> saveLocally(SurveyFormData data) =>
      LocalStorageService.instance.saveSurvey(data.toJson());
}
