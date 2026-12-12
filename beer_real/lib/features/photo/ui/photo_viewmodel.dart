import 'dart:io';

import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';

class PhotoViewmodel extends StatefulWidget {
  const PhotoViewmodel({super.key, required this.camera});

  final CameraDescription camera;

  @override
  PhotoViewmodelState createState() => PhotoViewmodelState();
}

class PhotoViewmodelState extends State<PhotoViewmodel> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;

  @override
  void initState() {
    super.initState();

    _controller = CameraController(widget.camera, ResolutionPreset.medium);

    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Show us the beer!')),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return CameraPreview(_controller);
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          try {
            await _initializeControllerFuture;

            final photo = await _controller.takePicture();

            if (!context.mounted) return;

            await Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => DisplayPhotoScreen(photoPath: photo.path),
              ),
            );
          } catch (e) {
            print(e);
          }
        },
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}

class DisplayPhotoScreen extends StatelessWidget {
  final String photoPath;

  const DisplayPhotoScreen({super.key, required this.photoPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('That\'s a nice beer!')),
      body: Image.file(File(photoPath)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _uploadPhoto(photoPath),
        child: Icon(Icons.upload_file_outlined),
      ),
    );
  }
}

Future<void> _uploadPhoto(String photoPath) async {
  return;
}
