import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../controllers/app_controller.dart';
import '../data/models/content_item.dart';
import '../data/static_data.dart';
import '../app/routes.dart';
import '../utils/constants.dart';
import '../widgets/content_card.dart';
import '../widgets/search_bar_widget.dart';

class SearchResultsScreen extends StatefulWidget {
  final String query;

  const SearchResultsScreen({super.key, required this.query});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late TextEditingController _searchController;
  late String _currentQuery;
  ContentCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _currentQuery = widget.query;
    _searchController = TextEditingController(text: widget.query);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ContentItem> get _filteredResults {
    List<ContentItem> results = StaticData.search(_currentQuery);
    if (_selectedCategory != null) {
      results = results
          .where((item) => item.category == _selectedCategory)
          .toList();
    }
    return results;
  }

  @override
  Widget build(BuildContext context) {
    final appController = Provider.of<AppController>(context);
    final language = appController.preferences.language;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          language == 'Hindi' ? 'खोज परिणाम' : 'Search Results',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back_rounded),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SearchBarWidget(
                  controller: _searchController,
                  hintText: language == 'Hindi' ? 'खोजें...' : 'Search...',
                  onSubmitted: (query) {
                    setState(() => _currentQuery = query);
                  },
                  onChanged: (query) {
                    setState(() => _currentQuery = query);
                  },
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildFilterChip(
                        language == 'Hindi' ? 'सभी' : 'All',
                        null,
                        AppTheme.primaryColor,
                      ),
                      _buildFilterChip(
                        language == 'Hindi' ? 'कविताएं' : 'Rhymes',
                        ContentCategory.rhymes,
                        AppTheme.accentPink,
                      ),
                      _buildFilterChip(
                        language == 'Hindi' ? 'रंग' : 'Colors',
                        ContentCategory.colors,
                        AppTheme.accentBlue,
                      ),
                      _buildFilterChip(
                        language == 'Hindi' ? 'गणित' : 'Maths',
                        ContentCategory.maths,
                        AppTheme.accentYellow,
                      ),
                      _buildFilterChip(
                        language == 'Hindi' ? 'ज्ञान' : 'Knowledge',
                        ContentCategory.knowledge,
                        AppTheme.accentPurple,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _filteredResults.isEmpty
                ? _buildEmptyState(context, language)
                : _buildResultsList(context, language),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    String label,
    ContentCategory? category,
    Color color,
  ) {
    final isSelected = _selectedCategory == category;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => setState(() => _selectedCategory = category),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? color : color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: color,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, String language) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppTheme.accentBlue.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                '🔍',
                style: TextStyle(fontSize: 50),
              ),
            ),
          ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
          const SizedBox(height: 24),
          Text(
            language == 'Hindi' ? 'कोई परिणाम नहीं' : 'No Results Found',
            style: Theme.of(context).textTheme.headlineMedium,
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              language == 'Hindi'
                  ? AppConstants.noResultsMessageHindi
                  : AppConstants.noResultsMessage,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
    );
  }

  Widget _buildResultsList(BuildContext context, String language) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: _filteredResults.length,
      itemBuilder: (context, index) {
        final item = _filteredResults[index];
        return ContentCard(
          item: item,
          language: language,
          isGridView: true,
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.contentDetail,
            arguments: item,
          ),
        ).animate(delay: (index * 30).ms).fadeIn().scale(
              begin: const Offset(0.9, 0.9),
              end: const Offset(1, 1),
            );
      },
    );
  }
}