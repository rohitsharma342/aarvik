import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/controllers/api_integration_controller.dart';
import 'package:aarvik_app/data/models/api_models.dart';
import 'package:aarvik_app/data/content_cache.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadDashboardData();
    });
  }

  Future<void> _loadDashboardData() async {
    final controller = context.read<ApiIntegrationController>();
    await Future.wait([
      controller.loadTrendingRhymes(limit: 10),
      controller.loadContent(limit: 20),
    ]);
    final cache = ContentCache();
    cache.cacheTrendingRhymes(controller.trendingRhymes);
    cache.cacheContentList(controller.content);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Consumer<ApiIntegrationController>(
        builder: (context, controller, child) {
          return RefreshIndicator(
            onRefresh: _loadDashboardData,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTrendingSection(controller),
                  const SizedBox(height: 16),
                  _buildContentSection(controller),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTrendingSection(ApiIntegrationController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Trending Rhymes',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        if (controller.trendingRhymesState == ApiState.loading)
          const Center(child: CircularProgressIndicator())
        else if (controller.trendingRhymesState == ApiState.error)
          _buildErrorWidget(
            controller.errorMessage ?? 'Failed to load trending rhymes',
            () => controller.loadTrendingRhymes(),
          )
        else if (controller.trendingRhymes.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('No trending rhymes available'),
            ),
          )
        else
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.trendingRhymes.length,
              itemBuilder: (context, index) {
                final rhyme = controller.trendingRhymes[index];
                return _buildRhymeCard(rhyme);
              },
            ),
          ),
      ],
    );
  }

  Widget _buildContentSection(ApiIntegrationController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Educational Content',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        if (controller.contentState == ApiState.loading)
          const Center(child: CircularProgressIndicator())
        else if (controller.contentState == ApiState.error)
          _buildErrorWidget(
            controller.errorMessage ?? 'Failed to load content',
            () => controller.loadContent(),
          )
        else if (controller.content.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('No content available'),
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: controller.content.length,
            itemBuilder: (context, index) {
              final content = controller.content[index];
              return _buildContentCard(content);
            },
          ),
      ],
    );
  }

  Widget _buildRhymeCard(RhymeModel rhyme) {
    return Card(
      margin: const EdgeInsets.only(right: 12),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            '/rhyme-detail',
            arguments: rhyme.id,
          );
        },
        child: SizedBox(
          width: 160,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (rhyme.thumbnailUrl != null)
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                  child: Image.network(
                    rhyme.thumbnailUrl!,
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 100,
                        color: Colors.grey[300],
                        child: const Icon(Icons.music_note, size: 40),
                      );
                    },
                  ),
                )
              else
                Container(
                  height: 100,
                  color: Colors.grey[300],
                  child: const Center(child: Icon(Icons.music_note, size: 40)),
                ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rhyme.title,
                      style: Theme.of(context).textTheme.titleSmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rhyme.category,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContentCard(ContentModel content) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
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
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.pushNamed(
            context,
            '/content-detail',
            arguments: content.id,
          );
        },
      ),
    );
  }

  Widget _buildErrorWidget(String message, VoidCallback onRetry) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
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
      ),
    );
  }
}
