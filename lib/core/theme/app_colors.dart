import 'package:flutter/material.dart';

/// Palette centralisée de l'application.
///
/// Toutes les couleurs "métier" (variation boursière, badges de rubrique...)
/// passent par cette classe afin d'éviter les valeurs codées en dur dans les
/// widgets et de faciliter un futur dark mode.
class AppColors {
  const AppColors._();

  // Couleurs de marque
  static const Color primary = Color(0xFF0C2340); // bleu marine "finance"
  static const Color accent = Color(0xFFD4A017); // or / valeur

  // Textes
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textMuted = Color(0xFF9A9A9A);

  // Surfaces
  static const Color background = Color(0xFFFAFAF8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE6E4DD);

  // Sémantique marché (hausse / baisse)
  static const Color marketUp = Color(0xFF1D9E75);
  static const Color marketDown = Color(0xFFD85A30);

  /// Couleur associée à chaque rubrique, utilisée pour les badges et chips.
  static const Map<String, Color> categoryColors = {
    'Bourse': Color(0xFF185FA5),
    'Immobilier': Color(0xFF3B6D11),
    'Placements': Color(0xFF534AB7),
    'Fiscalité': Color(0xFF854F0B),
    'Assurance': Color(0xFF993556),
    'Retraite': Color(0xFF5F5E5A),
  };

  static Color categoryColor(String category) =>
      categoryColors[category] ?? primary;
}
