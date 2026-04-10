import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/controllers/api_integration_controller.dart';
import 'package:aarvik_app/data/models/api_models.dart';
import 'package:aarvik_app/data/content_cache.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<String, RhymeModel> _resolvedRhymes = {};
  final Map<String, ContentModel> _resolvedContent = {};
  bool _isResolving = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadFavorites();
    });
  }

  Future<void> _loadFavorites() async {
    final controller = context.read<ApiIntegrationController>();
    await controller.loadFavorites();
    await _resolveFavoriteItems();
  }

  Future<void> _resolveFavoriteItems() async {
    if (_isResolving) return;
    setState(() => _isResolving = true);

    final controller = context.read<ApiIntegrationController>();
    final cache = ContentCache();

    for (final favorite in controller.favorites) {
      if (favorite.itemType == 'rhyme' && favorite.rhymeId != null) {
        final cachedRhyme = cache.getRhyme(favorite.rhymeId!);
        if (cachedRhyme != null) {
          _resolvedRhymes[favorite.rhymeId!] = cachedRhyme;
        } else {
          try {
            await controller.loadRhymeById(favorite.rhymeId!);
            if (controller.selectedRhyme != null) {
              _resolvedRhymes[favorite.rhymeId!] = controller.selectedRhyme!;
              cache.cacheRhyme(controller.selectedRhyme!);
            }
          } catch (e) {
            debugPrint('Failed to resolve rhyme ${favorite.rhymeId}: $e');
          }
        }
      } else if (favorite.itemType == 'content' && favorite.contentId != null) {
        final cachedContent = cache.getContent(favorite.contentId!);
        if (cachedContent != null) {
          _resolvedContent[favorite.contentId!] = cachedContent;
        } else {
          try {
            await controller.loadContentById(favorite.contentId!);
            if (controller.selectedContent != null) {
              _resolvedContent[favorite.contentId!] = controller.selectedContent!;
              cache.cacheContent(controller.selectedContent!);
            }
          } catch (e) {
            debugPrint('Failed to resolve content ${favorite.contentId}: $e');
          }
        }
      }
    }

    if (mounted) {
      setState(() => _isResolving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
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
          if (controller.favoritesState == ApiState.loading || _isResolving) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.favoritesState == ApiState.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 8),
                  Text(
                    controller.errorMessage ?? 'Failed to load favorites',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _loadFavorites,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final rhymeFavorites = controller.favorites
              .where((f) => f.itemType == 'rhyme' && f.rhymeId != null)
              .toList();
          final contentFavorites = controller.favorites
              .where((f) => f.itemType == 'content' && f.contentId != null)
              .toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _buildRhymesList(rhymeFavorites, controller),
              _buildContentList(contentFavorites, controller),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRhymesList(
    List<FavoriteModel> favorites,
    ApiIntegrationController controller,
  ) {
    if (favorites.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.music_note, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('No favorite rhymes yet'),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadFavorites,
      child: ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final favorite = favorites[index];
          final rhyme = _resolvedRhymes[favorite.rhymeId];

          if (rhyme == null) {
            return ListTile(
              leading: Container(
                width: 56,
                height: 56,
                color: Colors.grey[300],
                child: const Icon(Icons.music_note),
              ),
              title: Text('Rhyme ID: ${favorite.rhymeId}'),
              subtitle: const Text('Loading...'),
            );
          }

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
            subtitle: Text(rhyme.category),
            trailing: IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () {
                controller.removeFavorite(
                  itemId: rhyme.id,
                  itemType: 'rhyme',
                );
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
        },
      ),
    );
  }

  Widget _buildContentList(
    List<FavoriteModel> favorites,
    ApiIntegrationController controller,
  ) {
    if (favorites.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.image, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('No favorite content yet'),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadFavorites,
      child: ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final favorite = favorites[index];
          final content = _resolvedContent[favorite.contentId];

          if (content == null) {
            return ListTile(
              leading: Container(
                width: 56,
                height: 56,
                color: Colors.grey[300],
                child: const Icon(Icons.image),
              ),
              title: Text('Content ID: ${favorite.contentId}'),
              subtitle: const Text('Loading...'),
            );
          }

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
            subtitle: Text(content.category),
            trailing: IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () {
                controller.removeFavorite(
                  itemId: content.id,
                  itemType: 'content',
                );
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
        },
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
