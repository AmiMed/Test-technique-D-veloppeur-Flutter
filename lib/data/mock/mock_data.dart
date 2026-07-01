import '../models/article.dart';
import '../models/category.dart';
import '../models/stock_index.dart';

class MockData {
  const MockData._();
  // Un ensemble de données fictives pour les articles, les catégories et les indices boursiers.
  static final List<Category> categories = [
    const Category(id: 'bourse', label: 'Bourse', icon: 'chart_line'),
    const Category(id: 'immobilier', label: 'Immobilier', icon: 'home'),
    const Category(id: 'placements', label: 'Placements', icon: 'briefcase'),
    const Category(id: 'fiscalite', label: 'Fiscalité', icon: 'receipt'),
    const Category(id: 'assurance', label: 'Assurance', icon: 'shield'),
    const Category(id: 'retraite', label: 'Retraite', icon: 'clock'),
  ];

  // Un ensemble de données fictives pour les indices boursiers.
  static final List<StockIndex> stockIndices = [
    const StockIndex(label: 'CAC 40', variationPercent: 0.42),
    const StockIndex(label: 'LVMH', variationPercent: -1.10),
    const StockIndex(label: 'TotalEnergies', variationPercent: 0.85),
    const StockIndex(label: 'Nasdaq', variationPercent: 1.23),
  ];

  static final Article heroArticle = Article(
    id: 'hero-1',
    title: 'La BCE surprend les marchés avec sa nouvelle politique de taux',
    category: 'Bourse',
    publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
    author: 'Rédaction',
    imagePath: 'assets/images/img1.webp',
  );

// Un ensemble de données fictives pour les articles.
  static final List<Article> articles = [
    Article(
      id: 'hero-1',
      title: 'La BCE surprend les marchés avec sa nouvelle politique de taux',
      category: 'Bourse',
      publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
      author: 'Rédaction',
      imagePath: 'assets/images/img1.webp',
    ),
    Article(
      id: 'hero-2',
      title: 'Immobilier : pourquoi le marché se stabilise enfin en 2026',
      category: 'Immobilier',
      publishedAt: DateTime.now().subtract(const Duration(hours: 3)),
      author: 'Marie Dupont',
      imagePath: 'assets/images/img2.webp',
    ),
    Article(
      id: 'hero-3',
      title: 'Plan d\'épargne retraite : les nouveautés qui changent tout',
      category: 'Retraite',
      publishedAt: DateTime.now().subtract(const Duration(hours: 4)),
      author: 'Jean Martin',
      imagePath: 'assets/images/img3.webp',
    ),

    Article(
      id: 'a1',
      title: 'Crédit immobilier : les taux repartent à la baisse cet été',
      category: 'Immobilier',
      publishedAt: DateTime.now().subtract(const Duration(hours: 5)),
      author: 'Sophie Leroy',
      imagePath: 'assets/images/img4.webp',
    ),
    Article(
      id: 'a2',
      title: 'Inflation : l\'horizon s\'éclaire pour les ménages français',
      category: 'Économie',
      publishedAt: DateTime.now().subtract(const Duration(hours: 6)),
      imagePath: 'assets/images/img1.webp',
    ),
    Article(
      id: 'a3',
      title: 'Pouvoir d\'achat : les mesures attendues pour la rentrée',
      category: 'Économie',
      publishedAt: DateTime.now().subtract(const Duration(hours: 8)),
      author: 'Lucas Bernard',
      imagePath: 'assets/images/img5.webp',
    ),

    Article(
      id: 'a4',
      title: 'PER : ce qui change pour votre déclaration 2026',
      category: 'Fiscalité',
      publishedAt: DateTime.now().subtract(const Duration(days: 1)),
      isPremium: true,
      imagePath: 'assets/images/img5.webp',
    ),
    Article(
      id: 'a5',
      title: 'Ces valeurs du CAC 40 à surveiller avant les résultats trimestriels',
      category: 'Bourse',
      publishedAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      author: 'Thomas Petit',
      imagePath: 'assets/images/img2.webp',
    ),
    Article(
      id: 'a6',
      title: 'Notre palmarès des meilleures assurances vie du moment',
      category: 'Placements',
      publishedAt: DateTime.now().subtract(const Duration(days: 1, hours: 6)),
      isPremium: true,
      imagePath: 'assets/images/img3.webp',
    ),
    Article(
      id: 'a7',
      title: 'Bitcoin et cryptos : comment déclarer ses gains sans se tromper',
      category: 'Fiscalité',
      publishedAt: DateTime.now().subtract(const Duration(days: 2)),
      imagePath: 'assets/images/img4.webp', 
    ),

    Article(
      id: 'a8',
      title: 'Retraite : 3 stratégies pour optimiser vos derniers versements',
      category: 'Retraite',
      publishedAt: DateTime.now().subtract(const Duration(days: 2, hours: 4)),
      isPremium: true,
      imagePath: 'assets/images/img1.webp',
    ),
    Article(
      id: 'a9',
      title: 'SCPI : faut-il encore investir dans la pierre papier ?',
      category: 'Placements',
      publishedAt: DateTime.now().subtract(const Duration(days: 3)),
      author: 'Claire Moreau',
      imagePath: 'assets/images/img3.webp',
    ),
    Article(
      id: 'a10',
      title: 'Assurance emprunteur : le droit au changement simplifié',
      category: 'Assurance',
      publishedAt: DateTime.now().subtract(const Duration(days: 3, hours: 5)),
      imagePath: 'assets/images/img2.webp',
    ),
  ];
}