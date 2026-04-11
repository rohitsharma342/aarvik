import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/content_provider.dart';
import 'package:aarvik_app/providers/favorites_provider.dart';
import 'package:aarvik_app/providers/recently_played_provider.dart';
import 'package:aarvik_app/widgets/trending_section.dart';
import 'package:aarvik_app/widgets/favorites_section.dart';
import 'package:aarvik_app/widgets/recently_played_section.dart';
import 'package:aarvik_app/widgets/category_tabs.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final contentProvider = context.read<ContentProvider>();
    final favoritesProvider = context.read<FavoritesProvider>();
    final recentlyPlayedProvider = context.read<RecentlyPlayedProvider>();

    await Future.wait([
      contentProvider.fetchAllContent(),
      contentProvider.fetchTrendingContent(),
      favoritesProvider.fetchFavorites(),
      recentlyPlayedProvider.fetchRecentlyPlayed(),
    ]);
  }

  void _navigateToContentDetail(String contentId) {
    Navigator.pushNamed(context, '/content-detail', arguments: contentId);
  }

  void _navigateToSearch() {
    Navigator.pushNamed(context, '/search');
  }

  void _navigateToSettings() {
    Navigator.pushNamed(context, '/settings');
  }

  void _navigateToFavorites() {
    Navigator.pushNamed(context, '/favorites');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aarvik'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _navigateToSearch,
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: _navigateToFavorites,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _navigateToSettings,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TrendingSection(onContentTap: _navigateToContentDetail),
              const SizedBox(height: 16),
              RecentlyPlayedSection(onContentTap: _navigateToContentDetail),
              const SizedBox(height: 16),
              FavoritesSection(onContentTap: _navigateToContentDetail),
              const SizedBox(height: 16),
              SizedBox(
                height: 500,
                child: CategoryTabs(onContentTap: _navigateToContentDetail),
              ),
            ],
          ),
        ),
      ),
    );
  }
}