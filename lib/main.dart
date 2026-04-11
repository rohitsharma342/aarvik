import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/content_provider.dart';
import 'package:aarvik_app/providers/settings_provider.dart';
import 'package:aarvik_app/data/models/content_model.dart';

void main() {
  runApp(const AarvikApp());
}

class AarvikApp extends StatelessWidget {
  const AarvikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ContentProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: MaterialApp(
        title: 'Aarvik',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });
  }

  Future<void> _loadInitialData() async {
    final contentProvider = context.read<ContentProvider>();
    final settingsProvider = context.read<SettingsProvider>();
    
    await Future.wait([
      contentProvider.loadTrendingContent(limit: 10),
      contentProvider.loadAllContent(),
      settingsProvider.loadSettings(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aarvik'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Consumer<ContentProvider>(
        builder: (context, contentProvider, child) {
          if (contentProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (contentProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${contentProvider.error}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadInitialData,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _loadInitialData,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (contentProvider.trendingContent.isNotEmpty) ...[
                  const Text(
                    'Trending',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 180,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: contentProvider.trendingContent.length,
                      itemBuilder: (context, index) {
                        final content = contentProvider.trendingContent[index];
                        return _ContentCard(content: content);
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                const Text(
                  'All Content',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                if (contentProvider.allContent.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Text('No content available'),
                    ),
                  )
                else
                  ...contentProvider.allContent.map(
                    (content) => _ContentListTile(content: content),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ContentCard extends StatelessWidget {
  final ContentModel content;

  const _ContentCard({required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            context.read<ContentProvider>().playContent(content.id);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  color: Colors.grey[300],
                  child: content.imageUrl.isNotEmpty
                      ? Image.network(
                          content.imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.image,
                            size: 48,
                          ),
                        )
                      : const Center(
                          child: Icon(Icons.music_note, size: 48),
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      content.category,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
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
}

class _ContentListTile extends StatelessWidget {
  final ContentModel content;

  const _ContentListTile({required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: content.imageUrl.isNotEmpty
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    content.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.image),
                  ),
                )
              : const Icon(Icons.music_note),
        ),
        title: Text(content.title),
        subtitle: Text(content.category),
        trailing: IconButton(
          icon: const Icon(Icons.play_circle_outline),
          onPressed: () {
            context.read<ContentProvider>().playContent(content.id);
          },
        ),
        onTap: () {
          context.read<ContentProvider>().playContent(content.id);
        },
      ),
    );
  }
}