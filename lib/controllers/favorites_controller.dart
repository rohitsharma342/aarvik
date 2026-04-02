import 'package:flutter/material.dart';
import '../data/models/content_item.dart';
import '../data/static_data.dart';
import '../utils/storage_helper.dart';

class FavoritesController extends ChangeNotifier {
  List<String> _favoriteIds = [];
  bool _isLoading = true;

  List<String> get favoriteIds => _favoriteIds;
  bool get isLoading => _isLoading;

  FavoritesController() {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    _favoriteIds = await StorageHelper.loadFavorites();

    _isLoading = false;
    notifyListeners();
  }

  bool isFavorite(String contentId) {
    return _favoriteIds.contains(contentId);
  }

  Future<void> toggleFavorite(String contentId) async {
    if (_favoriteIds.contains(contentId)) {
      _favoriteIds.remove(contentId);
    } else {
      _favoriteIds.add(contentId);
    }
    await StorageHelper.saveFavorites(_favoriteIds);
    notifyListeners();
  }

  Future<void> removeFavorite(String contentId) async {
    _favoriteIds.remove(contentId);
    await StorageHelper.saveFavorites(_favoriteIds);
    notifyListeners();
  }

  List<ContentItem> getFavoriteItems() {
    return _favoriteIds
        .map((id) => StaticData.allContent.firstWhere(
              (item) => item.id == id,
              orElse: () => StaticData.allContent.first,
            ))
        .where((item) => StaticData.allContent.any((i) => i.id == item.id))
        .toList();
  }

  Future<void> clearFavorites() async {
    _favoriteIds = [];
    await StorageHelper.saveFavorites(_favoriteIds);
    notifyListeners();
  }
}