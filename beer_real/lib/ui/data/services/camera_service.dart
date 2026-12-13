import 'package:camera/camera.dart';

class CameraService {
  Future<CameraDescription> getBackCamera() async {
    final cameras = await availableCameras();
    return cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );
  }
}
