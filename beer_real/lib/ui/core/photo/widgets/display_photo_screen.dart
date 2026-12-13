import 'dart:io';

import 'package:beer_real/ui/core/photo/viewmodel/photo_viewmodel.dart';
import 'package:material_ui/material_ui.dart';

class DisplayPhotoScreen extends StatelessWidget {
  const DisplayPhotoScreen({
    super.key,
    required this.photoPath,
    required this._viewModel,
  });

  final PhotoViewModel _viewModel;

  final String photoPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('That\'s a nice beer')),
      body: Image.file(File(photoPath)),
      floatingActionButton: FloatingActionButton(
        onPressed: () async => await _viewModel.uploadPhoto(File(photoPath)),
        child: Icon(Icons.send_outlined),
      ),
    );
  }
}
