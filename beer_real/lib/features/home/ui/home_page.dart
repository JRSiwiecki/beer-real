import 'package:beer_real/features/photo/ui/photo_viewmodel.dart';
import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';

class BeerRealHomePage extends StatefulWidget {
  const BeerRealHomePage({super.key, required this.camera});

  final CameraDescription camera;

  @override
  State<StatefulWidget> createState() => _BeerRealHomePageState();
}

class _BeerRealHomePageState extends State<BeerRealHomePage> {
  late CameraDescription camera;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beer Real')),
      body: Center(child: Text('Post your beer!')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openCamera(context, widget),
        child: Icon(Icons.camera_alt_outlined),
      ),
    );
  }
}

void _openCamera(BuildContext context, BeerRealHomePage widget) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => PhotoViewmodel(camera: widget.camera),
    ),
  );
}
