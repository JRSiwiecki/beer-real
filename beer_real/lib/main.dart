import 'package:beer_real/ui/core/account/widgets/login_page.dart';
import 'package:beer_real/config/supabase.dart' as supabase_config;
import 'package:beer_real/ui/data/services/camera_service.dart';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: supabase_config.supabaseProjectUlr,
    publishableKey: supabase_config.supabasePublishableKey,
  );

  runApp(
    MultiProvider(
      providers: [Provider(create: (_) => CameraService())],
      child: const BeerRealApp(),
    ),
  );
}

class BeerRealApp extends StatelessWidget {
  const BeerRealApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beer Real',
      theme: ThemeData.dark(),
      home: LoginPage(),
    );
  }
}
