import 'package:material_ui/material_ui.dart';

void showSnackbar(BuildContext context, String text, bool isError) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text('Check your email for a login link!')));
}
