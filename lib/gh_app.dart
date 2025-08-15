import 'package:flutter/material.dart';

import 'core/const/const.dart';
import 'features/home/presentation/pages/home_page.dart';

class GHApp extends StatelessWidget {
  const GHApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomePage(),
    );
  }
}
