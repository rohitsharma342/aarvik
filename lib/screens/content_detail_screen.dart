import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:share_plus/share_plus.dart';
import '../config/theme.dart';
import '../controllers/app_controller.dart';
import '../controllers/audio_controller.dart';
import '../controllers/favorites_controller.dart';
import '../data/models/content_item.dart';
import '../widgets/audio_player_widget.dart';

class ContentDetailScreen extends StatefulWidget {
  final ContentItem item;

  const ContentDetailScreen({super.key, required this.item});

  @override
  State<ContentDetailScreen> createState() => _ContentDetailScreenState();
}

class _ContentDetailScreenState extends State<ContentDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppController>(context, listen: false)
          .addToRecentlyPlayed(widget.item.id);
    });
  }

  void _shareContent() {
    final appController = Provider.of<AppController>(context, listen: false);
    final language = appController.preferences.language;
    final title = widget.item.getTitle(language);
    final description = widget.item.getDescription(language);
    
    Share.share(
      'Check out this amazing rhyme!\n\n$title\n\n$description',
      subject: title,
    );
  }

  @override
  Widget build(BuildContext context) {
    final appController = Provider.of<AppController>(context);
    final favController = Provider.of<FavoritesController>(context);
    final language = appController.preferences.language;
    final isFavorite = favController.isFavorite(widget.item.id);
    final screenHeight = MediaQuery.of(context).size.height;
    final isRhyme = widget.item.category == ContentCategory.rhymes;

    final categoryColors = {
      ContentCategory.rhymes: AppTheme.accentPink,
      ContentCategory.colors: AppTheme.accentBlue,
      ContentCategory.maths: AppTheme.accentYellow,
      ContentCategory.knowledge: AppTheme.accentPurple,
    };
    final accentColor = categoryColors[widget.item.category] ?? AppTheme.primaryColor;

    final imageHeight = isRhyme ? screenHeight * 0.45 : 250.0;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              accentColor.withOpacity(0.2),
              AppTheme.backgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: _shareContent,
                          child: Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.share_rounded,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ).animate().fadeIn(delay: 100.ms).scale(
                              begin: const Offset(0.8, 0.8),
                              end: const Offset(1, 1),
                              duration: 300.ms,
                              curve: Curves.easeOutBack,
                            ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () => favController.toggleFavorite(widget.item.id),
                          child: Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: isFavorite ? Colors.red : AppTheme.textSecondary,
                            ),
                          ).animate(target: isFavorite ? 1 : 0).scale(
                                begin: const Offset(1, 1),
                                end: const Offset(1.1, 1.1),
                                duration: 200.ms,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Hero(
                        tag: 'content_${widget.item.id}',
                        child: Container(
                          width: double.infinity,
                          height: imageHeight,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(isRhyme ? 40 : 30),
                            boxShadow: [
                              BoxShadow(
                                color: accentColor.withOpacity(isRhyme ? 0.4 : 0.3),
                                blurRadius: isRhyme ? 40 : 30,
                                offset: Offset(0, isRhyme ? 20 : 15),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(isRhyme ? 40 : 30),
                            child: CachedNetworkImage(
                              imageUrl: widget.item.imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: accentColor.withOpacity(0.2),
                                child: const Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: accentColor.withOpacity(0.2),
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 50,
                                  color: accentColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 30),
                      Text(
                        widget.item.getTitle(language),
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(delay: 200.ms)
                          .slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          widget.item.category.name.toUpperCase(),
                          style: TextStyle(
                            color: accentColor,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ).animate().fadeIn(delay: 300.ms).scale(),
                      const SizedBox(height: 20),
                      Text(
                        widget.item.getDescription(language),
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppTheme.textSecondary,
                              height: 1.6,
                            ),
                        textAlign: TextAlign.center,
                      ).animate().fadeIn(delay: 400.ms),
                      const SizedBox(height: 40),
                      AudioPlayerWidget(
                        audioUrl: widget.item.audioUrl,
                        contentId: widget.item.id,
                        accentColor: accentColor,
                      ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2, end: 0),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}