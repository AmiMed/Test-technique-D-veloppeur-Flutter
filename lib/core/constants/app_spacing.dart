/// Échelle d'espacement unique de l'app (multiples de 4).
///
/// Utiliser ces constantes plutôt que des "magic numbers" dispersés dans
/// les widgets garantit une grille visuelle cohérente et facilite les
/// ajustements globaux (ex: resserrer toute l'UI en changeant une valeur).
class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

class AppRadius {
  const AppRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 999;
}
