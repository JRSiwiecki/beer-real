import 'dart:io';

import 'package:beer_real/ui/core/home/widgets/home_page.dart';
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

  Future<void> _onUploadPhoto(BuildContext context) async {
    await _viewModel.uploadPhoto(File(photoPath));

    if (!context.mounted) return;

    await Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => BeerRealHomePage()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('That\'s a nice beer')),
      body: Image.file(File(photoPath)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onUploadPhoto(context),
        child: Icon(Icons.send_outlined),
      ),
    );
  }
}
