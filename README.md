# Remarque :
Cette application est réalisée uniquement dans le cadre d’un TP pédagogique. Il ne s’agit pas d’un projet officiel de la commune de Berkane et elle n’est affiliée à aucune administration. Les données et fonctionnalités présentées sont fictives et servent uniquement à une démonstration.

# Berkane — Services numériques de la Commune (Flutter)

Application mobile 100 % frontend (sans backend) : تقييم الخدمات · الإعلانات · الشكايات · التبليغات.
Les demandes et les réponses au questionnaire sont enregistrées **uniquement sur l'appareil**.

## Mise en route (prototype de démonstration)
1. `flutter create --platforms=android,ios .` (le projet ne contient pas les dossiers android/ios)
2. `flutter pub get`
3. Accueil : `assets/images/home/` contient l'en-tête (partie haute de l'image de référence, pixels inchangés) et les éléments graphiques extraits de la maquette (icônes, silhouette, pictos de navigation)
4. Police Tajawal : copier les .ttf dans `assets/fonts/` et décommenter le bloc `fonts:` de `pubspec.yaml`
5. Icône : `dart run flutter_launcher_icons`
6. `flutter analyze` puis `flutter run`

## Autorisations à ajouter après l'étape 1
- Android (`android/app/src/main/AndroidManifest.xml`) :
  `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, et dans `<queries>` les intents `https`, `mailto`, `tel`.
- iOS (`ios/Runner/Info.plist`) : `NSLocationWhenInUseUsageDescription`, `NSCameraUsageDescription`,
  `NSPhotoLibraryUsageDescription`, `LSApplicationQueriesSchemes` (https, mailto, tel).

## Contenus à modifier dans le code
- Annonces : `lib/data/announcements_data.dart` (ajouter / modifier / supprimer un bloc).
- Page « الجماعة » : `lib/data/commune_info.dart` (les valeurs `null` / `[]` affichent un emplacement à compléter).
- Catégories des formulaires : `lib/data/request_categories.dart`.

## Structure
`lib/models` · `lib/data` · `lib/services` · `lib/utils` · `lib/views` · `lib/widgets`
