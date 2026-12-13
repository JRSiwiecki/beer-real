import 'package:beer_real/ui/core/photo/viewmodel/photo_viewmodel.dart';
import 'package:beer_real/ui/core/photo/widgets/display_photo_screen.dart';
import 'package:beer_real/ui/data/services/camera_service.dart';
import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class PhotoScreen extends StatefulWidget {
  const PhotoScreen({super.key});

  @override
  State<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends State<PhotoScreen> {
  late final PhotoViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = PhotoViewModel(cameraService: context.read<CameraService>());
    _viewModel.initialize();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _onTakePhoto() async {
    final path = await _viewModel.takePhoto();
    if (path == null || !mounted) return;

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            DisplayPhotoScreen(photoPath: path, viewModel: _viewModel),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Show us the beer')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.initializing) {
            return const Center(child: CircularProgressIndicator());
          }
          if (_viewModel.error != null) {
            return Center(child: Text(_viewModel.error!));
          }
          return CameraPreview(_viewModel.controller!);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onTakePhoto,
        child: const Icon(Icons.camera_alt_outlined),
      ),
    );
  }
}
