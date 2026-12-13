import 'dart:io';

import 'package:beer_real/config/supabase.dart';
import 'package:beer_real/ui/data/services/camera_service.dart';
import 'package:beer_real/utils/file_compressor.dart';
import 'package:beer_real/utils/rng.dart';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PhotoViewModel extends ChangeNotifier {
  PhotoViewModel({required this._cameraService});

  final CameraService _cameraService;
  final SupabaseClient _supabase = Supabase.instance.client;

  CameraController? controller;
  bool initializing = true;
  String? error;

  Future<void> initialize() async {
    try {
      final camera = await _cameraService.getBackCamera();
      controller = CameraController(camera, ResolutionPreset.medium);
      await controller!.initialize();
    } catch (e) {
      error = 'Could not start the camera';
    } finally {
      initializing = false;
      notifyListeners(); // "state changed, rebuild anyone listening"
    }
  }

  /// Returns the photo's path, or null if it failed.
  Future<String?> takePhoto() async {
    final c = controller;
    if (c == null || !c.value.isInitialized) return null;
    try {
      final photo = await c.takePicture();
      return photo.path;
    } catch (e) {
      error = 'Could not take the photo';
      notifyListeners();
      return null;
    }
  }

  Future<void> uploadPhoto(File file) async {
    final user = _supabase.auth.currentUser;

    if (user == null) {
      return;
    }

    final fileName = getRandomString(10);
    final userId = user.id;
    final path = '$userId/$fileName';

    final compressedFile = await compressFile(file);

    await _supabase.storage
        .from(supabaseBeerPhotosBucketName)
        .upload(
          path,
          compressedFile,
          fileOptions: const FileOptions(upsert: true),
        );
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
