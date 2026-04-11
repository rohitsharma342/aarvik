import 'package:flutter/material.dart';
import '../data/models/content_item.dart';
import '../utils/storage_helper.dart';

class FavoritesController extends ChangeNotifier {
  List<String> _favoriteIds = [];
  List<ContentItem> _favoriteItems = [];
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

  void setFavoriteItems(List<ContentItem> items) {
    _favoriteItems = items;
    notifyListeners();
  }

  List<ContentItem> getFavoriteItems() {
    return _favoriteItems;
  }

  Future<void> clearFavorites() async {
    _favoriteIds = [];
    _favoriteItems = [];
    await StorageHelper.saveFavorites(_favoriteIds);
    notifyListeners();
  }
}