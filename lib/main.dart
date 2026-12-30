import 'package:flutter/material.dart';

import 'screens/first_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Suitmedia Test',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const FirstScreen(),
    );
  }
}
