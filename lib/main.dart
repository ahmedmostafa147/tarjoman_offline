import 'package:flutter/material.dart';

import 'app.dart';
import 'service_locator.dart';

Future<void> main() async {
  // Ensure that the Flutter binding is initialized before calling native code.
  WidgetsFlutterBinding.ensureInitialized();

  // Setup all the dependencies (Services and Cubits) for the app.
  await setupLocator();

  // Run the main application widget.
  runApp(const TranslatorApp());
}
