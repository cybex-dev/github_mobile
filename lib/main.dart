import 'package:flutter/material.dart';
import 'package:github_mobile/gh_app.dart';

import 'injection_container.dart' as sl;

void main() {
  /// Ensure that the Flutter engine is initialized before running the app
  WidgetsFlutterBinding.ensureInitialized();

  /// Initialize the dependency injection container
  sl.init();

  /// Run the app
  runApp(const GHApp());
}
