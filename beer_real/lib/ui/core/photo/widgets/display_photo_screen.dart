import 'dart:io';

import 'package:material_ui/material_ui.dart';

class DisplayPhotoScreen extends StatelessWidget {
  const DisplayPhotoScreen({super.key, required this.photoPath});

  final String photoPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('That\'s a nice beer')),
      body: Image.file(File(photoPath)),
      floatingActionButton: FloatingActionButton(
        onPressed: null,
        child: Icon(Icons.upload_file_outlined),
      ),
    );
  }
}
