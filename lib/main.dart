import 'package:flutter/material.dart';
import 'features/screens/splash/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LeRevenuApp());
}

class LeRevenuApp extends StatelessWidget {
  const LeRevenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Le Revenu',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(), 
    );
  }
}