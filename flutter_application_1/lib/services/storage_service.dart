import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/supabase_config.dart';

class PickedImageData {
  final Uint8List bytes;
  final String extension;
  final String mimeType;
  final String fileName;

  const PickedImageData({
    required this.bytes,
    required this.extension,
    required this.mimeType,
    required this.fileName,
  });
}

class StorageService {
  final ImagePicker _picker = ImagePicker();

  Future<PickedImageData?> pickImage({
    ImageSource source = ImageSource.gallery,
    int maxWidth = 1280,
    int imageQuality = 85,
  }) async {
    final picked = await _picker.pickImage(
      source: source,
      maxWidth: maxWidth.toDouble(),
      imageQuality: imageQuality,
    );
    if (picked == null) return null;

    final bytes = await picked.readAsBytes();
    final nameParts = picked.name.split('.');
    final ext = nameParts.length > 1 ? nameParts.last.toLowerCase() : 'jpg';
    final mime = picked.mimeType ?? (ext == 'png' ? 'image/png' : 'image/jpeg');

    return PickedImageData(
      bytes: bytes,
      extension: ext,
      mimeType: mime,
      fileName: picked.name,
    );
  }

  Future<String> uploadPublicImage({
    required String bucket,
    required PickedImageData image,
    String? prefix,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) {
      throw const StorageException('You must be signed in to upload photos.');
    }

    final fileName =
        '${prefix ?? 'img'}_${DateTime.now().millisecondsSinceEpoch}.${image.extension}';
    final storagePath = '${user.id}/$fileName';

    await supabase.storage.from(bucket).uploadBinary(
          storagePath,
          image.bytes,
          fileOptions: FileOptions(
            contentType: image.mimeType,
            upsert: true,
          ),
        );

    return supabase.storage.from(bucket).getPublicUrl(storagePath);
  }

  Future<String> uploadPetMedicalDocument({
    required int petId,
    required Uint8List bytes,
    required String extension,
    required String mimeType,
  }) async {
    final fileName =
        'doc_${DateTime.now().millisecondsSinceEpoch}.$extension';
    final storagePath = 'pets/$petId/$fileName';

    await supabase.storage.from('medical-documents').uploadBinary(
          storagePath,
          bytes,
          fileOptions: FileOptions(
            contentType: mimeType,
            upsert: true,
          ),
        );

    return storagePath;
  }

  Future<String> getMedicalDocumentSignedUrl(String storagePath) async {
    return supabase.storage
        .from('medical-documents')
        .createSignedUrl(storagePath, 3600);
  }
}
