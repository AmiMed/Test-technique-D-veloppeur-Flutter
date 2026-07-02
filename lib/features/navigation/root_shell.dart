import 'package:flutter/material.dart';
import '../../features/widgets/common/app_bottom_nav_bar.dart';
import '../screens/home/home_screen.dart';
import '../screens/bourse/bourse_screen.dart';
import '../screens/placements/placements_screen.dart';
import '../screens/boutique/boutique_screen.dart';
import '../screens/contact/contact_screen.dart';

// Un widget d'écran racine qui gère la navigation entre les différents écrans de l'application à l'aide d'une barre de navigation inférieure.
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _currentIndex = 0;

  static const _screens = [
    HomeScreen(),
    BourseScreen(),
    PlacementsScreen(),
    BoutiqueScreen(),
    ContactScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}