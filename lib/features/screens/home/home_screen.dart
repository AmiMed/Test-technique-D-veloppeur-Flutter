import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/article.dart';
import '../../widgets/common/section_header.dart';
import '../../widgets/home/app_bottom_nav_bar.dart';
import '../../widgets/home/article_list_tile.dart';
import '../../widgets/home/category_chips_row.dart';
import '../../widgets/home/hero_article_card.dart';
import '../../widgets/home/stock_ticker_bar.dart';
import '../../widgets/home/slide_in_panel.dart';           
import '../../widgets/home/promo_panel_content.dart'; 
import '../../widgets/home/newsletter_banner.dart';
import '../../widgets/home/thematic_section_block.dart';
import '../../widgets/home/video_carousel.dart';
import '../../widgets/home/all_articles_modal.dart';


// Un widget d'écran principal qui affiche les articles, les catégories, les sections thématiques et un panneau coulissant pour l'analyse.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedCategoryId;
  int _navIndex = 0;
  bool _isPanelOpen = false;

  List<Article> get _filteredArticles {
    if (_selectedCategoryId == null) return MockData.articles;
    final category = MockData.categories
        .firstWhere((c) => c.id == _selectedCategoryId)
        .label;
    return MockData.articles.where((a) => a.category == category).toList();
  }

  void _openArticle(Article article) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Ouvrir : ${article.title}')),
    );
  }

  void _openPanel() => setState(() => _isPanelOpen = true);
  void _closePanel() => setState(() => _isPanelOpen = false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/images/logo.webp',
          height: 24, 
          fit: BoxFit.contain, 
        ),
        actions: [
             Container(
            margin: const EdgeInsets.only(right: AppSpacing.xs),
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Redirection vers la page d\'abonnement...'),
                    backgroundColor: Colors.red,
                  ),
                );
              },
                style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                minimumSize: Size.zero, 
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                "S'abonner",
                style: TextStyle(
                  fontWeight: FontWeight.w600, 
                  fontSize: 12,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Rechercher',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Compte',
            onPressed: () {},
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: () async {
              await Future.delayed(const Duration(milliseconds: 600));
            },
            child: CustomScrollView(
             slivers: [
              SliverToBoxAdapter(child: StockTickerBar(indices: MockData.stockIndices)),
              const SliverToBoxAdapter(child: Divider(height: 1)),

              const SliverToBoxAdapter(child: NewsletterBanner()),
              
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sm)),
              SliverToBoxAdapter(
                child: HeroArticleCard(
                  articles: MockData.articles.take(3).toList(),
                  onTap: (article) => _openArticle(article),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),

              SliverToBoxAdapter(
                child: CategoryChipsRow(
                  categories: MockData.categories,
                  selectedId: _selectedCategoryId,
                  onSelected: (id) => setState(() => _selectedCategoryId = _selectedCategoryId == id ? null : id),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sm)),

              SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'À la une',
                  onSeeAll: () {
                    AllArticlesModal.show(
                      context: context,
                      articles: MockData.articles, 
                      categories: MockData.categories,
                      onArticleTap: _openArticle,
                    );
                  },
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sm)),
            
                          SliverPadding(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                            sliver: SliverList.separated(
                              itemCount: _filteredArticles.length > 5 
                                  ? 5 
                                  : _filteredArticles.length,
                              separatorBuilder: (_, __) =>
                                  const Divider(height: 1, color: AppColors.border),
                              itemBuilder: (context, index) {
                                final article = _filteredArticles[index];
                                return ArticleListTile(
                                  key: ValueKey(article.id),
                                  article: article,
                                  onTap: () => _openArticle(article),
                                );
                              },
                            ),
                          ),

                SliverToBoxAdapter(
                  child: ThematicSectionBlock(
                    title: 'Économie',
                    mainArticle: MockData.articles[0], 
                    subArticles: MockData.articles.sublist(1, 4),
                    onSeeAll: () {},
                    onArticleTap: _openArticle,
                  ),
                ),

                SliverToBoxAdapter(
                  child: ThematicSectionBlock(
                    title: 'Finance',
                    mainArticle: MockData.articles[4],
                    subArticles: MockData.articles.sublist(5, 8),
                    onSeeAll: () {},
                    onArticleTap: _openArticle,
                  ),
                ),

                const SliverToBoxAdapter(child: VideoCarousel()),
                const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxl)),

              ],
            ),
          ),

          if (_isPanelOpen)
            GestureDetector(
              onTap: _closePanel,
              child: Container(color: Colors.black26),
            ),

          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            right: _isPanelOpen ? 0 : -MediaQuery.of(context).size.width * 0.85,
            top: 0,
            bottom: 0,
            width: MediaQuery.of(context).size.width * 0.85,
            child: SlideInPanel(
              title: 'Bitcoin',
              onClose: _closePanel,
              child: NewArticlePanelContent(onClose: _closePanel),
            ),
          ),
        ],
      ),
          floatingActionButton: _isPanelOpen
          ? null
          : FloatingActionButton.extended(
              onPressed: _openPanel,
              icon: const Icon(Icons.trending_up),
              label: const Text('Lire l\'analyse'),
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
      ),
    );
  }
}