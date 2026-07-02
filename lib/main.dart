import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/navigation/root_shell.dart';

void main() {
  runApp(const LeRevenuApp());
}

class LeRevenuApp extends StatelessWidget {
  const LeRevenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Le Revenu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const RootShell(),
    );
  }
}