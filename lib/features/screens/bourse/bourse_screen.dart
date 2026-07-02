import 'package:flutter/material.dart';


/// Screen Bourse
class BourseScreen extends StatelessWidget {
  const BourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Screen Bourse', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
    );
  }
}