import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/favorites_provider.dart';
import 'package:aarvik_app/widgets/content_card.dart';
import 'package:aarvik_app/widgets/loading_widget.dart';
import 'package:aarvik_app/widgets/error_widget.dart';
import 'package:aarvik_app/widgets/empty_state_widget.dart';

class FavoritesSection extends StatelessWidget {
  final Function(String contentId)? onContentTap;

  const FavoritesSection({super.key, this.onContentTap});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritesProvider>(
      builder: (context, favoritesProvider, child) {
        if (favoritesProvider.state == FavoritesLoadingState.loading &&
            favoritesProvider.favoriteContent.isEmpty) {
          return const SizedBox(
            height: 200,
            child: LoadingWidget(message: 'Loading favorites...'),
          );
        }

        if (favoritesProvider.state == FavoritesLoadingState.error &&
            favoritesProvider.favoriteContent.isEmpty) {
          return SizedBox(
            height: 200,
            child: ApiErrorWidget(
              message: favoritesProvider.errorMessage ?? 'Failed to load favorites',
              onRetry: () => favoritesProvider.fetchFavorites(),
            ),
          );
        }

        if (favoritesProvider.favoriteContent.isEmpty) {
          return const SizedBox(
            height: 200,
            child: EmptyStateWidget(
              title: 'No favorites yet',
              subtitle: 'Tap the heart icon on any content to add it here',
              icon: Icons.favorite_border,
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  const Icon(Icons.favorite, color: Colors.red),
                  const SizedBox(width: 8),
                  Text(
                    'Favorites',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                itemCount: favoritesProvider.favoriteContent.length,
                itemBuilder: (context, index) {
                  final content = favoritesProvider.favoriteContent[index];
                  return SizedBox(
                    width: 220,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: ContentCard(
                        content: content,
                        onTap: () => onContentTap?.call(content.id),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}