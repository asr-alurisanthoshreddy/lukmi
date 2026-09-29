import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/navigation/presentation/screens/main_navigation_screen.dart';

class LukmiApp extends StatelessWidget {
  const LukmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lukmi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainNavigationScreen(),
    );
  }
}
