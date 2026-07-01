import 'package:flutter/foundation.dart';


@immutable
// Un modèle de données représentant un article avec ses propriétés et méthodes associées.
class Article {
  final String id;
  final String title;
  final String category;
  final String? imageUrl;
  final DateTime publishedAt;
  final bool isPremium;
  final String? author;
  final String? imagePath; 

  const Article({
    required this.id,
    required this.title,
    required this.category,
    required this.publishedAt,
    this.imageUrl,
    this.isPremium = false,
    this.author,
    this.imagePath
  });

/// Creates an Article instance from a JSON map.
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      imageUrl: json['imageUrl'] as String?,
      publishedAt: DateTime.parse(json['publishedAt'] as String),
      isPremium: json['isPremium'] as bool? ?? false,
      author: json['author'] as String?,
    );
  }

 /// Returns a human-readable string representing the time elapsed since the article was published.
  String get relativeTime {
    final diff = DateTime.now().difference(publishedAt);
    if (diff.inMinutes < 60) return 'Il y a ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'Il y a ${diff.inHours} h';
    return 'Il y a ${diff.inDays} j';
  }
}
