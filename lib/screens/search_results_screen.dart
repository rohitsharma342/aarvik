import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/search_provider.dart';
import 'package:aarvik_app/widgets/content_card.dart';
import 'package:aarvik_app/widgets/loading_widget.dart';
import 'package:aarvik_app/widgets/error_widget.dart';
import 'package:aarvik_app/widgets/empty_state_widget.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = ['All', 'rhymes', 'colors', 'maths', 'knowledge'];
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    final query = _searchController.text.trim();
    final searchProvider = context.read<SearchProvider>();
    searchProvider.search(
      query: query.isNotEmpty ? query : null,
      category: _selectedCategory == 'All' ? null : _selectedCategory,
    );
  }

  void _navigateToContentDetail(String contentId) {
    Navigator.pushNamed(context, '/content-detail', arguments: contentId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search content...',
            border: InputBorder.none,
          ),
          onSubmitted: (_) => _performSearch(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _performSearch,
          ),
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              context.read<SearchProvider>().clearSearch();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                      _performSearch();
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Consumer<SearchProvider>(
              builder: (context, searchProvider, child) {
                if (searchProvider.state == SearchLoadingState.idle) {
                  return const EmptyStateWidget(
                    title: 'Search for content',
                    subtitle: 'Enter a search term or select a category',
                    icon: Icons.search,
                  );
                }

                if (searchProvider.state == SearchLoadingState.loading) {
                  return const LoadingWidget(message: 'Searching...');
                }

                if (searchProvider.state == SearchLoadingState.error) {
                  return ApiErrorWidget(
                    message: searchProvider.errorMessage ?? 'Search failed',
                    onRetry: _performSearch,
                  );
                }

                if (searchProvider.searchResults.isEmpty) {
                  return EmptyStateWidget(
                    title: 'No results found',
                    subtitle: 'Try a different search term or category',
                    icon: Icons.search_off,
                    onAction: () {
                      _searchController.clear();
                      searchProvider.clearSearch();
                    },
                    actionLabel: 'Clear Search',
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
                  itemCount: searchProvider.searchResults.length,
                  itemBuilder: (context, index) {
                    final content = searchProvider.searchResults[index];
                    return ContentCard(
                      content: content,
                      onTap: () => _navigateToContentDetail(content.id),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}