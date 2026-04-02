import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../controllers/app_controller.dart';
import '../controllers/favorites_controller.dart';
import '../data/models/content_item.dart';
import '../data/static_data.dart';
import '../app/routes.dart';
import '../widgets/content_card.dart';
import '../widgets/section_header.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/category_tab.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  int _bottomNavIndex = 0;

  final List<ContentCategory> _categories = [
    ContentCategory.rhymes,
    ContentCategory.colors,
    ContentCategory.maths,
    ContentCategory.knowledge,
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appController = Provider.of<AppController>(context);
    final language = appController.preferences.language;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            language == 'Hindi' ? 'नमस्ते! 👋' : 'Hello! 👋',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          Text(
                            language == 'Hindi'
                                ? 'आज क्या सीखें?'
                                : 'What shall we learn today?',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Center(
                          child: Text(
                            'A',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn().slideX(begin: -0.1, end: 0),
                  const SizedBox(height: 20),
                  SearchBarWidget(
                    controller: _searchController,
                    hintText: language == 'Hindi'
                        ? 'खोजें...'
                        : 'Search rhymes, colors...',
                    onSubmitted: (query) {
                      if (query.isNotEmpty) {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.searchResults,
                          arguments: query,
                        );
                      }
                    },
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1, end: 0),
                ],
              ),
            ),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  return CategoryTab(
                    category: _categories[index],
                    isSelected: _tabController.index == index,
                    language: language,
                    onTap: () {
                      setState(() {
                        _tabController.animateTo(index);
                      });
                    },
                  );
                },
              ),
            ).animate().fadeIn(delay: 200.ms),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: _categories.map((category) {
                  return _buildCategoryContent(category, language);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _bottomNavIndex,
        onTap: (index) {
          setState(() => _bottomNavIndex = index);
          if (index == 1) {
            Navigator.pushNamed(context, AppRoutes.favorites);
          } else if (index == 2) {
            Navigator.pushNamed(context, AppRoutes.settings);
          }
        },
      ),
    );
  }

  Widget _buildCategoryContent(ContentCategory category, String language) {
    final appController = Provider.of<AppController>(context);
    final favController = Provider.of<FavoritesController>(context);

    final categoryItems = StaticData.getByCategory(category);
    final recentItems = appController.getRecentlyPlayedItems()
        .where((item) => item.category == category)
        .take(5)
        .toList();
    final favoriteItems = favController.getFavoriteItems()
        .where((item) => item.category == category)
        .take(5)
        .toList();
    final trendingItems = categoryItems.where((item) => item.isTrending).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (favoriteItems.isNotEmpty) ...[
            SectionHeader(
              title: language == 'Hindi' ? 'पसंदीदा ⭐' : 'Favorites ⭐',
              onSeeAll: () => Navigator.pushNamed(context, AppRoutes.favorites),
            ),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: favoriteItems.length,
                itemBuilder: (context, index) {
                  return ContentCard(
                    item: favoriteItems[index],
                    language: language,
                    onTap: () => _openContent(favoriteItems[index]),
                  ).animate(delay: (index * 50).ms).fadeIn().slideX(begin: 0.1, end: 0);
                },
              ),
            ),
          ],
          if (recentItems.isNotEmpty) ...[
            SectionHeader(
              title: language == 'Hindi' ? 'हाल ही में 🕐' : 'Recently Played 🕐',
            ),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: recentItems.length,
                itemBuilder: (context, index) {
                  return ContentCard(
                    item: recentItems[index],
                    language: language,
                    onTap: () => _openContent(recentItems[index]),
                  ).animate(delay: (index * 50).ms).fadeIn().slideX(begin: 0.1, end: 0);
                },
              ),
            ),
          ],
          if (trendingItems.isNotEmpty) ...[
            SectionHeader(
              title: language == 'Hindi' ? 'ट्रेंडिंग 🔥' : 'Trending 🔥',
            ),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: trendingItems.length,
                itemBuilder: (context, index) {
                  return ContentCard(
                    item: trendingItems[index],
                    language: language,
                    onTap: () => _openContent(trendingItems[index]),
                  ).animate(delay: (index * 50).ms).fadeIn().slideX(begin: 0.1, end: 0);
                },
              ),
            ),
          ],
          SectionHeader(
            title: language == 'Hindi' ? 'सभी देखें 📚' : 'Explore All 📚',
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: categoryItems.length,
            itemBuilder: (context, index) {
              return ContentCard(
                item: categoryItems[index],
                language: language,
                isGridView: true,
                onTap: () => _openContent(categoryItems[index]),
              ).animate(delay: (index * 30).ms).fadeIn().scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1));
            },
          ),
        ],
      ),
    );
  }

  void _openContent(ContentItem item) {
    Navigator.pushNamed(
      context,
      AppRoutes.contentDetail,
      arguments: item,
    );
  }
}