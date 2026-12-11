import 'package:beer_real/features/home/ui/home_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(BeerRealApp());
}

class BeerRealApp extends StatelessWidget {
  const BeerRealApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beer Real',
      theme: ThemeData.dark(),
      home: BeerRealHomePage(),
    );
  }
}
