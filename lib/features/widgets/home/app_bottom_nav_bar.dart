import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Barre de navigation inférieure personnalisée
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    (icon: Icons.home_rounded, label: 'Accueil'),
    (icon: Icons.show_chart_rounded, label: 'Bourse'),
    (icon: Icons.work_outline_rounded, label: 'Placements'),
    (icon: Icons.storefront_rounded, label: 'Boutique'),
    (icon: Icons.support_agent_rounded, label: 'Contact'),
  ];

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.primary.withOpacity(0.1),
      height: 64,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: [
        for (final item in _items)
          NavigationDestination(
            icon: Icon(item.icon, color: AppColors.textMuted),
            selectedIcon: Icon(item.icon, color: AppColors.primary),
            label: item.label,
          ),
      ],
    );
  }
}
