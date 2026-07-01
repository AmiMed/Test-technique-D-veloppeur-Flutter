import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/article.dart';
import '../../widgets/common/section_header.dart';

/// Un widget qui affiche une section thématique avec un article principal et une liste d'articles secondaires.
class ThematicSectionBlock extends StatelessWidget {
  final String title;
  final Article mainArticle;
  final List<Article> subArticles; 
  final VoidCallback onSeeAll;
  final ValueChanged<Article> onArticleTap;

  const ThematicSectionBlock({
    super.key,
    required this.title,
    required this.mainArticle,
    required this.subArticles,
    required this.onSeeAll,
    required this.onArticleTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: Column(
        children: [
          SectionHeader(title: title, onSeeAll: onSeeAll),
          const SizedBox(height: AppSpacing.md),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 5,
                child: GestureDetector(
                  onTap: () => onArticleTap(mainArticle),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                                          ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                        child: mainArticle.imagePath != null
                            ? Image.asset(
                                mainArticle.imagePath!,
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                height: 120,
                                color: AppColors.surface,
                                child: const Icon(Icons.image, color: Colors.grey, size: 40),
                              ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),

              Expanded(
                flex: 6,
                child: Column(
                  children: List.generate(subArticles.length, (index) {
                    final article = subArticles[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == subArticles.length - 1 ? 0 : AppSpacing.md,
                      ),
                      child: GestureDetector(
                        onTap: () => onArticleTap(article),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 6),
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: AppColors.marketDown,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                article.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1.4,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
          const Divider(height: 1, color: AppColors.border),
        ],
      ),
    );
  }
}