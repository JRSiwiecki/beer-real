import 'package:beer_real/features/home/ui/home_page.dart';
import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  // Ensure that plugin services are initialized so that `availableCameras()`
  // can be called before `runApp()`
  WidgetsFlutterBinding.ensureInitialized();

  // Obtain a list of the available cameras on the device.
  final cameras = await availableCameras();

  runApp(BeerRealApp(camera: cameras.first));
}

class BeerRealApp extends StatelessWidget {
  const BeerRealApp({super.key, required this.camera});

  final CameraDescription camera;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beer Real',
      theme: ThemeData.dark(),
      home: BeerRealHomePage(camera: camera),
    );
  }
}
