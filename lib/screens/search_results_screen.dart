import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/controllers/api_integration_controller.dart';
import 'package:aarvik_app/data/models/api_models.dart';
import 'package:aarvik_app/data/content_cache.dart';

class SearchResultsScreen extends StatefulWidget {
  final String? initialQuery;
  final String? category;
  final String? contentType;

  const SearchResultsScreen({
    super.key,
    this.initialQuery,
    this.category,
    this.contentType,
  });

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedCategory;
  String? _selectedLanguage;
  String? _selectedAgeGroup;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _searchQuery = widget.initialQuery ?? '';
    _searchController.text = _searchQuery;
    _selectedCategory = widget.category;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _performSearch();
    });
  }

  Future<void> _performSearch() async {
    final controller = context.read<ApiIntegrationController>();
    final cache = ContentCache();

    await Future.wait([
      controller.loadRhymes(
        search: _searchQuery.isNotEmpty ? _searchQuery : null,
        category: _selectedCategory,
        language: _selectedLanguage,
        ageGroup: _selectedAgeGroup,
      ),
      controller.loadContent(
        search: _searchQuery.isNotEmpty ? _searchQuery : null,
        category: _selectedCategory,
        language: _selectedLanguage,
        ageGroup: _selectedAgeGroup,
      ),
    ]);

    cache.cacheRhymes(controller.rhymes);
    cache.cacheContentList(controller.content);
  }

  void _onSearchSubmitted(String query) {
    setState(() => _searchQuery = query);
    _performSearch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search...',
            border: InputBorder.none,
          ),
          onSubmitted: _onSearchSubmitted,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _onSearchSubmitted(_searchController.text),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Rhymes'),
            Tab(text: 'Content'),
          ],
        ),
      ),
      body: Consumer<ApiIntegrationController>(
        builder: (context, controller, child) {
          return TabBarView(
            controller: _tabController,
            children: [
              _buildRhymesTab(controller),
              _buildContentTab(controller),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRhymesTab(ApiIntegrationController controller) {
    if (controller.rhymesState == ApiState.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.rhymesState == ApiState.error) {
      return _buildErrorWidget(
        controller.errorMessage ?? 'Failed to search rhymes',
        _performSearch,
      );
    }

    if (controller.rhymes.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('No rhymes found'),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _performSearch,
      child: ListView.builder(
        itemCount: controller.rhymes.length,
        itemBuilder: (context, index) {
          final rhyme = controller.rhymes[index];
          return _buildRhymeListItem(rhyme, controller);
        },
      ),
    );
  }

  Widget _buildContentTab(ApiIntegrationController controller) {
    if (controller.contentState == ApiState.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.contentState == ApiState.error) {
      return _buildErrorWidget(
        controller.errorMessage ?? 'Failed to search content',
        _performSearch,
      );
    }

    if (controller.content.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('No content found'),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _performSearch,
      child: ListView.builder(
        itemCount: controller.content.length,
        itemBuilder: (context, index) {
          final content = controller.content[index];
          return _buildContentListItem(content, controller);
        },
      ),
    );
  }

  Widget _buildRhymeListItem(RhymeModel rhyme, ApiIntegrationController controller) {
    final isFavorite = controller.isFavorite(rhyme.id, 'rhyme');

    return ListTile(
      leading: rhyme.thumbnailUrl != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                rhyme.thumbnailUrl!,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 56,
                    height: 56,
                    color: Colors.grey[300],
                    child: const Icon(Icons.music_note),
                  );
                },
              ),
            )
          : Container(
              width: 56,
              height: 56,
              color: Colors.grey[300],
              child: const Icon(Icons.music_note),
            ),
      title: Text(rhyme.title),
      subtitle: Text('${rhyme.category} • ${rhyme.language}'),
      trailing: IconButton(
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: isFavorite ? Colors.red : null,
        ),
        onPressed: () {
          if (isFavorite) {
            controller.removeFavorite(itemId: rhyme.id, itemType: 'rhyme');
          } else {
            controller.addFavorite(itemId: rhyme.id, itemType: 'rhyme');
          }
        },
      ),
      onTap: () {
        Navigator.pushNamed(
          context,
          '/rhyme-detail',
          arguments: rhyme.id,
        );
      },
    );
  }

  Widget _buildContentListItem(ContentModel content, ApiIntegrationController controller) {
    final isFavorite = controller.isFavorite(content.id, 'content');

    return ListTile(
      leading: content.imageUrl.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                content.imageUrl,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 56,
                    height: 56,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image),
                  );
                },
              ),
            )
          : Container(
              width: 56,
              height: 56,
              color: Colors.grey[300],
              child: const Icon(Icons.image),
            ),
      title: Text(content.title),
      subtitle: Text('${content.category} • ${content.language}'),
      trailing: IconButton(
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: isFavorite ? Colors.red : null,
        ),
        onPressed: () {
          if (isFavorite) {
            controller.removeFavorite(itemId: content.id, itemType: 'content');
          } else {
            controller.addFavorite(itemId: content.id, itemType: 'content');
          }
        },
      ),
      onTap: () {
        Navigator.pushNamed(
          context,
          '/content-detail',
          arguments: content.id,
        );
      },
    );
  }

  Widget _buildErrorWidget(String message, VoidCallback onRetry) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) {
        String? tempCategory = _selectedCategory;
        String? tempLanguage = _selectedLanguage;
        String? tempAgeGroup = _selectedAgeGroup;

        return AlertDialog(
          title: const Text('Filters'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: tempCategory,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: const [
                    DropdownMenuItem(value: null, child: Text('All')),
                    DropdownMenuItem(value: 'colors', child: Text('Colors')),
                    DropdownMenuItem(value: 'shapes', child: Text('Shapes')),
                    DropdownMenuItem(value: 'animals', child: Text('Animals')),
                    DropdownMenuItem(value: 'maths', child: Text('Maths')),
                  ],
                  onChanged: (value) => tempCategory = value,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: tempLanguage,
                  decoration: const InputDecoration(labelText: 'Language'),
                  items: const [
                    DropdownMenuItem(value: null, child: Text('All')),
                    DropdownMenuItem(value: 'en', child: Text('English')),
                    DropdownMenuItem(value: 'hi', child: Text('Hindi')),
                    DropdownMenuItem(value: 'ta', child: Text('Tamil')),
                    DropdownMenuItem(value: 'te', child: Text('Telugu')),
                  ],
                  onChanged: (value) => tempLanguage = value,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: tempAgeGroup,
                  decoration: const InputDecoration(labelText: 'Age Group'),
                  items: const [
                    DropdownMenuItem(value: null, child: Text('All')),
                    DropdownMenuItem(value: '0-2', child: Text('0-2 years')),
                    DropdownMenuItem(value: '2-4', child: Text('2-4 years')),
                    DropdownMenuItem(value: '4-6', child: Text('4-6 years')),
                  ],
                  onChanged: (value) => tempAgeGroup = value,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _selectedCategory = tempCategory;
                  _selectedLanguage = tempLanguage;
                  _selectedAgeGroup = tempAgeGroup;
                });
                Navigator.pop(context);
                _performSearch();
              },
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }
}
