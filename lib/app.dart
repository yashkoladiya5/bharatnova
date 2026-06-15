import 'package:flutter/material.dart';
import 'core/theme/theme.dart';
import 'features/home/screens/home_screen.dart';

class BharatnovaApp extends StatelessWidget {
  const BharatnovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bharatnova',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
