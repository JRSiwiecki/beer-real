import 'package:material_ui/material_ui.dart';

class BeerRealHomePage extends StatelessWidget {
  const BeerRealHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beer Real')),
      body: Center(child: Text('Post your beer!')),
      floatingActionButton: FloatingActionButton(
        onPressed: null,
        child: Icon(Icons.camera_alt_outlined),
      ),
    );
  }
}
