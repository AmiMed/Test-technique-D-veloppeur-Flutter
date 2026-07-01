import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/article.dart';

/// Un widget qui affiche un carrousel d'articles "hero" avec auto-scroll et indicateurs de page.
class HeroArticleCard extends StatefulWidget {
  final List<Article> articles;
  final ValueChanged<Article> onTap;

  const HeroArticleCard({
    super.key,
    required this.articles,
    required this.onTap,
  });

  @override
  State<HeroArticleCard> createState() => _HeroArticleCardState();
}

/// Un widget d'état pour gérer le carrousel d'articles avec auto-scroll et indicateurs de page.
class _HeroArticleCardState extends State<HeroArticleCard> {
  late PageController _pageController;
  late Timer _timer;
  int _currentPage = 0;
  bool _isUserInteracting = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!_isUserInteracting && 
          _pageController.hasClients && 
          widget.articles.length > 1) {
        
        int nextPage = (_currentPage + 1) % widget.articles.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _onPageChanged(int page) {
    setState(() => _currentPage = page);
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.articles.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: SizedBox(
          height: 200,
          child: Stack(
            children: [
              NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification is ScrollStartNotification) {
                    _isUserInteracting = true;
                  } 
                  else if (notification is ScrollEndNotification) {
                    Future.delayed(const Duration(seconds: 4), () {
                      if (mounted) _isUserInteracting = false;
                    });
                  }
                  return false;
                },
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.articles.length,
                  onPageChanged: _onPageChanged,
                  itemBuilder: (context, index) {
                    return _BuildArticleCard(
                      article: widget.articles[index],
                      onTap: widget.onTap,
                    );
                  },
                ),
              ),

              if (widget.articles.length > 1)
                Positioned(
                  bottom: AppSpacing.sm,
                  right: AppSpacing.md,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(widget.articles.length, (index) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: _currentPage == index ? 18 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      );
                    }),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Un widget privé pour construire la carte d'article avec image, titre et auteur.
class _BuildArticleCard extends StatelessWidget {
  final Article article;
  final ValueChanged<Article> onTap;

  const _BuildArticleCard({required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final categoryColor = AppColors.categoryColor(article.category);

    return Material(
      color: AppColors.primary,
      child: InkWell(
        onTap: () => onTap(article),
        child: Stack(
          fit: StackFit.expand,
          children: [
                 if (article.imagePath != null)
                Image.asset(
                  article.imagePath!,
                  fit: BoxFit.cover,
                )
              else
                Container(color: AppColors.primary.withOpacity(0.9)),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black54, Colors.transparent],
                  stops: [0.0, 0.6],
                ),
              ),
            ),
            Positioned(
              top: AppSpacing.md,
              left: AppSpacing.md,
              child: _CategoryBadge(
                label: article.category,
                color: categoryColor,
              ),
            ),
            Positioned(
              left: AppSpacing.md,
              right: AppSpacing.md,
              bottom: AppSpacing.md,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    article.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${article.relativeTime} · ${article.author ?? "Rédaction"}',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Un widget privé pour représenter un badge de catégorie stylisé.
class _CategoryBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _CategoryBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}