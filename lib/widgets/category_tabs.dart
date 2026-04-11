import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/content_provider.dart';
import 'package:aarvik_app/widgets/content_card.dart';
import 'package:aarvik_app/widgets/loading_widget.dart';
import 'package:aarvik_app/widgets/error_widget.dart';
import 'package:aarvik_app/widgets/empty_state_widget.dart';

class CategoryTabs extends StatefulWidget {
  final Function(String contentId)? onContentTap;

  const CategoryTabs({super.key, this.onContentTap});

  @override
  State<CategoryTabs> createState() => _CategoryTabsState();
}

class _CategoryTabsState extends State<CategoryTabs> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _categories = ['rhymes', 'colors', 'maths', 'knowledge'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) {
      final category = _categories[_tabController.index];
      final contentProvider = context.read<ContentProvider>();
      if (contentProvider.getContentForCategory(category).isEmpty) {
        contentProvider.fetchContentByCategory(category);
      }
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  String _getCategoryDisplayName(String category) {
    switch (category) {
      case 'rhymes':
        return 'Rhymes';
      case 'colors':
        return 'Colors';
      case 'maths':
        return 'Maths';
      case 'knowledge':
        return 'Knowledge';
      default:
        return category;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'rhymes':
        return Icons.music_note;
      case 'colors':
        return Icons.palette;
      case 'maths':
        return Icons.calculate;
      case 'knowledge':
        return Icons.lightbulb;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: _categories.map((category) {
            return Tab(
              icon: Icon(_getCategoryIcon(category)),
              text: _getCategoryDisplayName(category),
            );
          }).toList(),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: _categories.map((category) {
              return _CategoryContentView(
                category: category,
                onContentTap: widget.onContentTap,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _CategoryContentView extends StatelessWidget {
  final String category;
  final Function(String contentId)? onContentTap;

  const _CategoryContentView({
    required this.category,
    this.onContentTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ContentProvider>(
      builder: (context, contentProvider, child) {
        final content = contentProvider.getContentForCategory(category);

        if (contentProvider.state == ContentLoadingState.loading && content.isEmpty) {
          return const LoadingWidget(message: 'Loading content...');
        }

        if (contentProvider.state == ContentLoadingState.error && content.isEmpty) {
          return ApiErrorWidget(
            message: contentProvider.errorMessage ?? 'Failed to load content',
            onRetry: () => contentProvider.fetchContentByCategory(category),
          );
        }

        if (content.isEmpty) {
          return EmptyStateWidget(
            title: 'No content available',
            subtitle: 'Check back later for new content',
            icon: Icons.inbox_outlined,
            onAction: () => contentProvider.fetchContentByCategory(category),
            actionLabel: 'Refresh',
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: content.length,
          itemBuilder: (context, index) {
            final item = content[index];
            return ContentCard(
              content: item,
              onTap: () => onContentTap?.call(item.id),
            );
          },
        );
      },
    );
  }
}