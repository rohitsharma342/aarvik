import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/favorites_provider.dart';
import 'package:aarvik_app/widgets/content_card.dart';
import 'package:aarvik_app/widgets/loading_widget.dart';
import 'package:aarvik_app/widgets/error_widget.dart';
import 'package:aarvik_app/widgets/empty_state_widget.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    await context.read<FavoritesProvider>().fetchFavorites();
  }

  void _navigateToContentDetail(String contentId) {
    Navigator.pushNamed(context, '/content-detail', arguments: contentId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: Consumer<FavoritesProvider>(
        builder: (context, favoritesProvider, child) {
          if (favoritesProvider.state == FavoritesLoadingState.loading &&
              favoritesProvider.favoriteContent.isEmpty) {
            return const LoadingWidget(message: 'Loading favorites...');
          }

          if (favoritesProvider.state == FavoritesLoadingState.error &&
              favoritesProvider.favoriteContent.isEmpty) {
            return ApiErrorWidget(
              message: favoritesProvider.errorMessage ?? 'Failed to load favorites',
              onRetry: _loadFavorites,
            );
          }

          if (favoritesProvider.favoriteContent.isEmpty) {
            return const EmptyStateWidget(
              title: 'No favorites yet',
              subtitle: 'Tap the heart icon on any content to add it to your favorites',
              icon: Icons.favorite_border,
            );
          }

          return RefreshIndicator(
            onRefresh: _loadFavorites,
            child: GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: favoritesProvider.favoriteContent.length,
              itemBuilder: (context, index) {
                final content = favoritesProvider.favoriteContent[index];
                return ContentCard(
                  content: content,
                  onTap: () => _navigateToContentDetail(content.id),
                );
              },
            ),
          );
        },
      ),
    );
  }
}