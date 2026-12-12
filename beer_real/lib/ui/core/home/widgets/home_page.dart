import 'package:beer_real/ui/core/photo/widgets/photo_screen.dart';
import 'package:material_ui/material_ui.dart';

class BeerRealHomePage extends StatefulWidget {
  const BeerRealHomePage({super.key});

  @override
  State<StatefulWidget> createState() => _BeerRealHomePageState();
}

class _BeerRealHomePageState extends State<BeerRealHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beer Real')),
      body: const Center(child: Text('Show us the beer')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openCamera(context),
        child: Icon(Icons.camera_alt_outlined),
      ),
    );
  }
}

void _openCamera(BuildContext context) {
  Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => const PhotoScreen()));
}
