import 'package:beer_real/ui/data/services/camera_service.dart';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

class PhotoViewModel extends ChangeNotifier {
  PhotoViewModel({required this._cameraService});

  final CameraService _cameraService;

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

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
