import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/controllers/api_integration_controller.dart';
import 'package:aarvik_app/data/content_cache.dart';

class ContentDetailScreen extends StatefulWidget {
  final String contentId;

  const ContentDetailScreen({super.key, required this.contentId});

  @override
  State<ContentDetailScreen> createState() => _ContentDetailScreenState();
}

class _ContentDetailScreenState extends State<ContentDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadContent();
    });
  }

  Future<void> _loadContent() async {
    final cache = ContentCache();
    final cachedContent = cache.getContent(widget.contentId);
    if (cachedContent == null) {
      final controller = context.read<ApiIntegrationController>();
      await controller.loadContentById(widget.contentId);
      if (controller.selectedContent != null) {
        cache.cacheContent(controller.selectedContent!);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Content Details'),
        actions: [
          Consumer<ApiIntegrationController>(
            builder: (context, controller, child) {
              if (controller.selectedContent == null) return const SizedBox();
              final isFavorite = controller.isFavorite(
                controller.selectedContent!.id,
                'content',
              );
              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                ),
                onPressed: () {
                  if (isFavorite) {
                    controller.removeFavorite(
                      itemId: controller.selectedContent!.id,
                      itemType: 'content',
                    );
                  } else {
                    controller.addFavorite(
                      itemId: controller.selectedContent!.id,
                      itemType: 'content',
                    );
                  }
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<ApiIntegrationController>(
        builder: (context, controller, child) {
          if (controller.contentState == ApiState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.contentState == ApiState.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 8),
                  Text(
                    controller.errorMessage ?? 'Failed to load content',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _loadContent,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final content = controller.selectedContent;
          if (content == null) {
            return const Center(child: Text('Content not found'));
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (content.imageUrl.isNotEmpty)
                  Image.network(
                    content.imageUrl,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 250,
                        color: Colors.grey[300],
                        child: const Icon(Icons.image, size: 64),
                      );
                    },
                  )
                else
                  Container(
                    width: double.infinity,
                    height: 250,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image, size: 64),
                  ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        content.title,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          Chip(label: Text(content.category)),
                          Chip(label: Text(content.language)),
                          Chip(label: Text(content.ageGroup)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (content.description != null) ...[
                        Text(
                          'Description',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(content.description!),
                        const SizedBox(height: 16),
                      ],
                      Text(
                        'Audio Description',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(content.audioDescription),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    context.read<ApiIntegrationController>().clearSelectedContent();
    super.dispose();
  }
}
