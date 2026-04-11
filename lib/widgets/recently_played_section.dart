import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/recently_played_provider.dart';
import 'package:aarvik_app/widgets/content_card.dart';
import 'package:aarvik_app/widgets/loading_widget.dart';
import 'package:aarvik_app/widgets/error_widget.dart';
import 'package:aarvik_app/widgets/empty_state_widget.dart';

class RecentlyPlayedSection extends StatelessWidget {
  final Function(String contentId)? onContentTap;

  const RecentlyPlayedSection({super.key, this.onContentTap});

  @override
  Widget build(BuildContext context) {
    return Consumer<RecentlyPlayedProvider>(
      builder: (context, recentlyPlayedProvider, child) {
        if (recentlyPlayedProvider.state == RecentlyPlayedLoadingState.loading &&
            recentlyPlayedProvider.recentlyPlayedContent.isEmpty) {
          return const SizedBox(
            height: 200,
            child: LoadingWidget(message: 'Loading recently played...'),
          );
        }

        if (recentlyPlayedProvider.state == RecentlyPlayedLoadingState.error &&
            recentlyPlayedProvider.recentlyPlayedContent.isEmpty) {
          return SizedBox(
            height: 200,
            child: ApiErrorWidget(
              message: recentlyPlayedProvider.errorMessage ?? 'Failed to load recently played',
              onRetry: () => recentlyPlayedProvider.fetchRecentlyPlayed(),
            ),
          );
        }

        if (recentlyPlayedProvider.recentlyPlayedContent.isEmpty) {
          return const SizedBox(
            height: 200,
            child: EmptyStateWidget(
              title: 'No recently played',
              subtitle: 'Start playing content to see it here',
              icon: Icons.history,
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
                  const Icon(Icons.history),
                  const SizedBox(width: 8),
                  Text(
                    'Recently Played',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  if (recentlyPlayedProvider.recentlyPlayedContent.isNotEmpty)
                    TextButton(
                      onPressed: () => recentlyPlayedProvider.clearRecentlyPlayed(),
                      child: const Text('Clear'),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                itemCount: recentlyPlayedProvider.recentlyPlayedContent.length,
                itemBuilder: (context, index) {
                  final content = recentlyPlayedProvider.recentlyPlayedContent[index];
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