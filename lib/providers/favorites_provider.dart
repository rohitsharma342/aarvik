import 'package:flutter/foundation.dart';
import 'package:aarvik_app/data/models/content_model.dart';
import 'package:aarvik_app/data/models/favorite_model.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';
import 'package:aarvik_app/core/network/api_exception.dart';
import 'package:aarvik_app/core/services/user_identity_service.dart';

enum FavoritesLoadingState { idle, loading, loaded, error }

class FavoritesProvider extends ChangeNotifier {
  final AppApiRepository _repository;

  FavoritesProvider({AppApiRepository? repository})
      : _repository = repository ?? AppApiRepository();

  FavoritesLoadingState _state = FavoritesLoadingState.idle;
  FavoritesLoadingState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<FavoriteModel> _favorites = [];
  List<FavoriteModel> get favorites => _favorites;

  List<ContentModel> _favoriteContent = [];
  List<ContentModel> get favoriteContent => _favoriteContent;

  final Set<String> _favoriteIds = {};
  Set<String> get favoriteIds => _favoriteIds;

  Future<void> fetchFavorites() async {
    _state = FavoritesLoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final userId = await UserIdentityService.getUserId();
      final response = await _repository.fetchFavorites(userId);
      _favorites = response.favorites;
      _favoriteContent = response.content;
      _favoriteIds.clear();
      for (final fav in _favorites) {
        _favoriteIds.add(fav.contentId);
      }
      _state = FavoritesLoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _state = FavoritesLoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _state = FavoritesLoadingState.error;
    }
    notifyListeners();
  }

  bool isFavorite(String contentId) {
    return _favoriteIds.contains(contentId);
  }

  Future<void> addFavorite(String contentId, {ContentModel? content}) async {
    try {
      final userId = await UserIdentityService.getUserId();
      final favorite = await _repository.addFavorite(userId, contentId);
      _favorites.add(favorite);
      _favoriteIds.add(contentId);
      if (content != null) {
        _favoriteContent.add(content);
      }
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to add favorite: $e');
    }
  }

  Future<void> removeFavorite(String contentId) async {
    try {
      final userId = await UserIdentityService.getUserId();
      await _repository.removeFavorite(userId, contentId);
      _favorites.removeWhere((f) => f.contentId == contentId);
      _favoriteContent.removeWhere((c) => c.id == contentId);
      _favoriteIds.remove(contentId);
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to remove favorite: $e');
    }
  }

  Future<void> toggleFavorite(String contentId, {ContentModel? content}) async {
    if (isFavorite(contentId)) {
      await removeFavorite(contentId);
    } else {
      await addFavorite(contentId, content: content);
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}