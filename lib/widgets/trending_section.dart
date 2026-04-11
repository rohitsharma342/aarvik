import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/content_provider.dart';
import 'package:aarvik_app/widgets/content_card.dart';
import 'package:aarvik_app/widgets/loading_widget.dart';
import 'package:aarvik_app/widgets/error_widget.dart';
import 'package:aarvik_app/widgets/empty_state_widget.dart';

class TrendingSection extends StatelessWidget {
  final Function(String contentId)? onContentTap;

  const TrendingSection({super.key, this.onContentTap});

  @override
  Widget build(BuildContext context) {
    return Consumer<ContentProvider>(
      builder: (context, contentProvider, child) {
        if (contentProvider.state == ContentLoadingState.loading &&
            contentProvider.trendingContent.isEmpty) {
          return const SizedBox(
            height: 200,
            child: LoadingWidget(message: 'Loading trending...'),
          );
        }

        if (contentProvider.state == ContentLoadingState.error &&
            contentProvider.trendingContent.isEmpty) {
          return SizedBox(
            height: 200,
            child: ApiErrorWidget(
              message: contentProvider.errorMessage ?? 'Failed to load trending',
              onRetry: () => contentProvider.fetchTrendingContent(),
            ),
          );
        }

        if (contentProvider.trendingContent.isEmpty) {
          return const SizedBox(
            height: 200,
            child: EmptyStateWidget(
              title: 'No trending content',
              icon: Icons.trending_up,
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
                  const Icon(Icons.trending_up),
                  const SizedBox(width: 8),
                  Text(
                    'Trending',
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
                itemCount: contentProvider.trendingContent.length,
                itemBuilder: (context, index) {
                  final content = contentProvider.trendingContent[index];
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