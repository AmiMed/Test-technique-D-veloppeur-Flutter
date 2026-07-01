import 'package:flutter/foundation.dart';

@immutable
// Un modèle de données représentant une catégorie avec ses propriétés associées.
class Category {
  final String id;
  final String label;
  final String icon; 
  const Category({
    required this.id,
    required this.label,
    required this.icon,
  });
}
