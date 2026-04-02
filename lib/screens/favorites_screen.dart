import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../controllers/app_controller.dart';
import '../controllers/favorites_controller.dart';
import '../data/models/content_item.dart';
import '../app/routes.dart';
import '../utils/constants.dart';
import '../widgets/content_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appController = Provider.of<AppController>(context);
    final favController = Provider.of<FavoritesController>(context);
    final language = appController.preferences.language;
    final favoriteItems = favController.getFavoriteItems();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          language == 'Hindi' ? 'पसंदीदा ⭐' : 'My Favorites ⭐',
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
      body: favoriteItems.isEmpty
          ? _buildEmptyState(context, language)
          : _buildFavoritesList(context, favoriteItems, language, favController),
    );
  }

  Widget _buildEmptyState(BuildContext context, String language) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: AppTheme.accentYellow.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                '⭐',
                style: TextStyle(fontSize: 60),
              ),
            ),
          ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
          const SizedBox(height: 24),
          Text(
            language == 'Hindi' ? 'कोई पसंदीदा नहीं!' : 'No Favorites Yet!',
            style: Theme.of(context).textTheme.headlineMedium,
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              language == 'Hindi'
                  ? AppConstants.noFavoritesMessageHindi
                  : AppConstants.noFavoritesMessage,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ).animate().fadeIn(delay: 300.ms),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () => Navigator.pushReplacementNamed(
              context,
              AppRoutes.dashboard,
            ),
            child: Text(
              language == 'Hindi' ? 'एक्सप्लोर करें' : 'Start Exploring',
            ),
          ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }

  Widget _buildFavoritesList(
    BuildContext context,
    List<ContentItem> items,
    String language,
    FavoritesController favController,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Dismissible(
          key: Key(item.id),
          direction: DismissDirection.endToStart,
          confirmDismiss: (direction) async {
            return await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Text(
                  language == 'Hindi' ? 'हटाएं?' : 'Remove?',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                content: Text(
                  language == 'Hindi'
                      ? 'क्या आप इसे पसंदीदा से हटाना चाहते हैं?'
                      : 'Do you want to remove this from favorites?',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(
                      language == 'Hindi' ? 'नहीं' : 'Cancel',
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: Text(
                      language == 'Hindi' ? 'हटाएं' : 'Remove',
                    ),
                  ),
                ],
              ),
            );
          },
          onDismissed: (direction) {
            favController.removeFavorite(item.id);
          },
          background: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.red.shade400,
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(
              Icons.delete_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ContentCard(
              item: item,
              language: language,
              isListView: true,
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.contentDetail,
                arguments: item,
              ),
            ),
          ).animate(delay: (index * 50).ms).fadeIn().slideX(begin: 0.1, end: 0),
        );
      },
    );
  }
}