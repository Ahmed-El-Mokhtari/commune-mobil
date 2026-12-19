import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

enum AttachmentSource { camera, gallery, video }

class PickedAttachment {
  final String path;
  final bool isVideo;
  const PickedAttachment({required this.path, required this.isVideo});

  String get fileName => path.split(RegExp(r'[\\/]')).last;
}

/// Choix d'une photo / vidéo et copie dans le dossier privé de l'application
/// (les fichiers temporaires du sélecteur peuvent être supprimés par le système).
class AttachmentService {
  final ImagePicker _picker = ImagePicker();

  Future<PickedAttachment?> pick(AttachmentSource source) async {
    XFile? file;
    switch (source) {
      case AttachmentSource.camera:
        file = await _picker.pickImage(source: ImageSource.camera, imageQuality: 85, maxWidth: 1920);
      case AttachmentSource.gallery:
        file = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 85, maxWidth: 1920);
      case AttachmentSource.video:
        file = await _picker.pickVideo(source: ImageSource.gallery, maxDuration: const Duration(minutes: 2));
    }
    if (file == null) return null;
    return PickedAttachment(path: file.path, isVideo: source == AttachmentSource.video);
  }

  /// Copie le fichier choisi et retourne son nouveau chemin permanent.
  Future<String> persist(PickedAttachment attachment, String requestId) async {
    final docs = await getApplicationDocumentsDirectory();
    final folder = Directory('${docs.path}${Platform.pathSeparator}attachments');
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }
    final target = '${folder.path}${Platform.pathSeparator}${requestId}_${attachment.fileName}';
    await File(attachment.path).copy(target);
    return target;
  }
}
