import 'package:flutter/foundation.dart';

@immutable
// Un modèle de données représentant un indice boursier avec ses propriétés et méthodes associées.
class StockIndex {
  final String label;
  final double variationPercent;

  const StockIndex({
    required this.label,
    required this.variationPercent,
  });

  bool get isPositive => variationPercent >= 0;

  String get formattedVariation {
    final sign = isPositive ? '+' : '';
    return '$sign${variationPercent.toStringAsFixed(2)}%';
  }
}
