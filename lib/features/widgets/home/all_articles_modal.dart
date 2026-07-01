import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/article.dart';
import '../../../data/models/category.dart';
import 'article_list_tile.dart';

/// Un modal qui affiche tous les articles avec un filtrage par catégorie.
class AllArticlesModal extends StatefulWidget {
  final List<Article> articles;
  final List<Category> categories;
  final ValueChanged<Article> onArticleTap;

  const AllArticlesModal({
    super.key,
    required this.articles,
    required this.categories,
    required this.onArticleTap,
  });

  static void show({
    required BuildContext context,
    required List<Article> articles,
    required List<Category> categories,
    required ValueChanged<Article> onArticleTap,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Fermer",
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, _, __) => AllArticlesModal(
        articles: articles,
        categories: categories,
        onArticleTap: onArticleTap,
      ),
      transitionBuilder: (context, animation, _, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        );
      },
    );
  }

  @override
  State<AllArticlesModal> createState() => _AllArticlesModalState();
}


// Un widget d'état pour gérer le filtrage des articles par catégorie dans le modal.
class _AllArticlesModalState extends State<AllArticlesModal> {
  String? _selectedCategoryId;

  List<Article> get _filteredArticles {
    if (_selectedCategoryId == null) return widget.articles;
    final category = widget.categories
        .firstWhere((c) => c.id == _selectedCategoryId)
        .label;
    return widget.articles.where((a) => a.category == category).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9, 
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            bottomLeft: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(-4, 0)),
          ],
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  children: [
                    const Text(
                      'Tous les articles',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),

              //  Filtres par catégorie
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                  children: [
                    _FilterChip(
                      label: 'Tout',
                      isSelected: _selectedCategoryId == null,
                      onTap: () => setState(() => _selectedCategoryId = null),
                    ),
                    ...widget.categories.map((cat) => _FilterChip(
                      label: cat.label,
                      isSelected: _selectedCategoryId == cat.id,
                      onTap: () => setState(() {
                        _selectedCategoryId = _selectedCategoryId == cat.id ? null : cat.id;
                      }),
                    )),
                  ],
                ),
              ),
              const Divider(height: 1),

              // Liste des articles
              Expanded(
                child: _filteredArticles.isEmpty
                    ? const Center(child: Text('Aucun article dans cette catégorie.'))
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                        itemCount: _filteredArticles.length,
                        separatorBuilder: (_, __) => const Divider(
                          height: 1, 
                          indent: AppSpacing.lg, 
                          endIndent: AppSpacing.lg, 
                          color: AppColors.border
                        ),
                        itemBuilder: (context, index) {
                          final article = _filteredArticles[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                            child: ArticleListTile(
                              article: article,
                              /// On ferme le modal et on notifie le parent de l'article sélectionné 
                              onTap: () {
                                Navigator.pop(context); 
                                widget.onArticleTap(article); 
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget privé pour les chips de filtre stylisés
class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: Material(
        color: isSelected ? AppColors.primary : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ),
    );
  }
}