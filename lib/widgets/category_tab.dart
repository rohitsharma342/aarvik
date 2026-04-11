import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../data/models/content_item.dart';
import '../utils/constants.dart';

class CategoryTab extends StatelessWidget {
  final ContentCategory category;
  final bool isSelected;
  final String language;
  final VoidCallback onTap;

  const CategoryTab({
    super.key,
    required this.category,
    required this.isSelected,
    required this.language,
    required this.onTap,
  });

  Color get _categoryColor {
    switch (category) {
      case ContentCategory.rhymes:
        return AppTheme.accentBlue;
      case ContentCategory.colors:
        return AppTheme.accentBlue;
      case ContentCategory.maths:
        return AppTheme.accentYellow;
      case ContentCategory.knowledge:
        return AppTheme.accentPurple;
    }
  }

  String get _categoryEmoji {
    switch (category) {
      case ContentCategory.rhymes:
        return '🎵';
      case ContentCategory.colors:
        return '🎨';
      case ContentCategory.maths:
        return '🔢';
      case ContentCategory.knowledge:
        return '📚';
    }
  }

  String get _categoryName {
    final names = language == 'Hindi'
        ? AppConstants.categoryNamesHindi
        : AppConstants.categoryNames;
    return names[category.name] ?? category.name;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? _categoryColor : _categoryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: _categoryColor,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: _categoryColor.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _categoryEmoji,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(width: 6),
            Text(
              _categoryName,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : _categoryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}