import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/user_provider.dart';
import 'screens/first_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provider di atas MaterialApp supaya bisa diakses semua layar.
    return ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: MaterialApp(
        title: 'Suitmedia Test',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const FirstScreen(),
      ),
    );
  }
}
