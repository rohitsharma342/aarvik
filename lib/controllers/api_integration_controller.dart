import 'package:flutter/foundation.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';
import 'package:aarvik_app/data/models/content_model.dart';
import 'package:aarvik_app/data/models/favorite_model.dart';
import 'package:aarvik_app/data/models/settings_model.dart';
import 'package:aarvik_app/data/models/recently_played_model.dart';
import 'package:aarvik_app/core/network/api_exception.dart';

enum LoadingState { idle, loading, loaded, error }

class ApiIntegrationController extends ChangeNotifier {
  final AppApiRepository _repository;

  ApiIntegrationController({AppApiRepository? repository})
      : _repository = repository ?? AppApiRepository();

  LoadingState _contentState = LoadingState.idle;
  LoadingState _trendingState = LoadingState.idle;
  LoadingState _favoritesState = LoadingState.idle;
  LoadingState _recentlyPlayedState = LoadingState.idle;
  LoadingState _settingsState = LoadingState.idle;
  LoadingState _searchState = LoadingState.idle;

  LoadingState get contentState => _contentState;
  LoadingState get trendingState => _trendingState;
  LoadingState get favoritesState => _favoritesState;
  LoadingState get recentlyPlayedState => _recentlyPlayedState;
  LoadingState get settingsState => _settingsState;
  LoadingState get searchState => _searchState;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<ContentModel> _contentList = [];
  List<ContentModel> get contentList => _contentList;

  List<ContentModel> _trendingList = [];
  List<ContentModel> get trendingList => _trendingList;

  List<ContentModel> _categoryContent = [];
  List<ContentModel> get categoryContent => _categoryContent;

  ContentModel? _selectedContent;
  ContentModel? get selectedContent => _selectedContent;

  List<FavoriteModel> _favorites = [];
  List<FavoriteModel> get favorites => _favorites;

  List<ContentModel> _favoriteContent = [];
  List<ContentModel> get favoriteContent => _favoriteContent;

  Set<String> _favoriteContentIds = {};
  Set<String> get favoriteContentIds => _favoriteContentIds;

  List<RecentlyPlayedModel> _recentlyPlayed = [];
  List<RecentlyPlayedModel> get recentlyPlayed => _recentlyPlayed;

  List<ContentModel> _recentlyPlayedContent = [];
  List<ContentModel> get recentlyPlayedContent => _recentlyPlayedContent;

  SettingsModel? _settings;
  SettingsModel? get settings => _settings;

  List<ContentModel> _searchResults = [];
  List<ContentModel> get searchResults => _searchResults;

  String _lastSearchQuery = '';
  String get lastSearchQuery => _lastSearchQuery;

  Future<void> fetchAllContent({
    String? category,
    String? language,
    String? search,
    int? limit,
    int? skip,
  }) async {
    _contentState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchContent(
        category: category,
        language: language,
        search: search,
        limit: limit,
        skip: skip,
      );
      _contentList = response.data;
      _contentState = LoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _contentState = LoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _contentState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<void> fetchContentById(String id) async {
    _contentState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedContent = await _repository.fetchContentById(id);
      _contentState = LoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _contentState = LoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _contentState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<void> fetchContentByCategory(
    String category, {
    int? limit,
    int? skip,
  }) async {
    _contentState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchContentByCategory(
        category,
        limit: limit,
        skip: skip,
      );
      _categoryContent = response.data;
      _contentState = LoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _contentState = LoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _contentState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<void> fetchTrendingContent({int? limit}) async {
    _trendingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchTrendingContent(limit: limit);
      _trendingList = response.data;
      _trendingState = LoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _trendingState = LoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _trendingState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<void> incrementPlayCount(String contentId) async {
    try {
      final updatedContent = await _repository.incrementPlayCount(contentId);
      if (_selectedContent?.id == contentId) {
        _selectedContent = updatedContent;
      }
      final index = _contentList.indexWhere((c) => c.id == contentId);
      if (index != -1) {
        _contentList[index] = updatedContent;
      }
      final trendingIndex = _trendingList.indexWhere((c) => c.id == contentId);
      if (trendingIndex != -1) {
        _trendingList[trendingIndex] = updatedContent;
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to increment play count: $e');
    }
  }

  Future<void> fetchFavorites(String userId) async {
    _favoritesState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchFavorites(userId);
      _favorites = response.favorites;
      _favoriteContent = response.content;
      _favoriteContentIds = _favorites.map((f) => f.contentId).toSet();
      _favoritesState = LoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _favoritesState = LoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _favoritesState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<bool> checkFavorite(String userId, String contentId) async {
    try {
      return await _repository.checkFavorite(userId, contentId);
    } catch (e) {
      debugPrint('Failed to check favorite: $e');
      return false;
    }
  }

  Future<void> addFavorite(String userId, String contentId) async {
    try {
      final favorite = await _repository.addFavorite(userId, contentId);
      _favorites.add(favorite);
      _favoriteContentIds.add(contentId);
      final content = _contentList.firstWhere(
        (c) => c.id == contentId,
        orElse: () => _trendingList.firstWhere(
          (c) => c.id == contentId,
          orElse: () => _categoryContent.firstWhere(
            (c) => c.id == contentId,
            orElse: () => throw Exception('Content not found'),
          ),
        ),
      );
      _favoriteContent.add(content);
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to add favorite: $e');
    }
  }

  Future<void> removeFavorite(String userId, String contentId) async {
    try {
      await _repository.removeFavorite(userId, contentId);
      _favorites.removeWhere((f) => f.contentId == contentId);
      _favoriteContent.removeWhere((c) => c.id == contentId);
      _favoriteContentIds.remove(contentId);
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to remove favorite: $e');
    }
  }

  bool isFavorite(String contentId) {
    return _favoriteContentIds.contains(contentId);
  }

  Future<void> toggleFavorite(String userId, String contentId) async {
    if (isFavorite(contentId)) {
      await removeFavorite(userId, contentId);
    } else {
      await addFavorite(userId, contentId);
    }
  }

  Future<void> fetchRecentlyPlayed(String userId, {int? limit}) async {
    _recentlyPlayedState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchRecentlyPlayed(
        userId,
        limit: limit,
      );
      _recentlyPlayed = response.recentlyPlayed;
      _recentlyPlayedContent = response.content;
      _recentlyPlayedState = LoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _recentlyPlayedState = LoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _recentlyPlayedState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<void> addRecentlyPlayed(String userId, String contentId) async {
    try {
      final recentlyPlayedItem = await _repository.addRecentlyPlayed(
        userId,
        contentId,
      );
      _recentlyPlayed.removeWhere((r) => r.contentId == contentId);
      _recentlyPlayed.insert(0, recentlyPlayedItem);
      final existingContent = _recentlyPlayedContent.firstWhere(
        (c) => c.id == contentId,
        orElse: () {
          final content = _contentList.firstWhere(
            (c) => c.id == contentId,
            orElse: () => _trendingList.firstWhere(
              (c) => c.id == contentId,
              orElse: () => _categoryContent.firstWhere(
                (c) => c.id == contentId,
                orElse: () => throw Exception('Content not found'),
              ),
            ),
          );
          return content;
        },
      );
      _recentlyPlayedContent.removeWhere((c) => c.id == contentId);
      _recentlyPlayedContent.insert(0, existingContent);
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to add recently played: $e');
    }
  }

  Future<void> clearRecentlyPlayed(String userId) async {
    try {
      await _repository.clearRecentlyPlayed(userId);
      _recentlyPlayed.clear();
      _recentlyPlayedContent.clear();
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to clear recently played: $e');
    }
  }

  Future<void> fetchSettings(String userId) async {
    _settingsState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _settings = await _repository.fetchSettings(userId);
      _settingsState = LoadingState.loaded;
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        _settings = null;
        _settingsState = LoadingState.loaded;
      } else {
        _errorMessage = e.message;
        _settingsState = LoadingState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _settingsState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<void> createSettings(SettingsModel settingsData) async {
    _settingsState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _settings = await _repository.createSettings(settingsData);
      _settingsState = LoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _settingsState = LoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _settingsState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<void> updateSettings(
    String userId,
    Map<String, dynamic> updates,
  ) async {
    try {
      _settings = await _repository.updateSettings(userId, updates);
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to update settings: $e');
    }
  }

  Future<void> deleteSettings(String userId) async {
    try {
      await _repository.deleteSettings(userId);
      _settings = null;
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to delete settings: $e');
    }
  }

  Future<void> searchContent({
    String? query,
    String? category,
    String? language,
    int? limit,
    int? skip,
  }) async {
    _searchState = LoadingState.loading;
    _errorMessage = null;
    _lastSearchQuery = query ?? '';
    notifyListeners();

    try {
      final response = await _repository.searchContent(
        query: query,
        category: category,
        language: language,
        limit: limit,
        skip: skip,
      );
      _searchResults = response.data;
      _searchState = LoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _searchState = LoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _searchState = LoadingState.error;
    }
    notifyListeners();
  }

  void clearSearchResults() {
    _searchResults = [];
    _lastSearchQuery = '';
    _searchState = LoadingState.idle;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearSelectedContent() {
    _selectedContent = null;
    notifyListeners();
  }

  Future<void> initializeUserData(String userId) async {
    await Future.wait([
      fetchAllContent(),
      fetchTrendingContent(),
      fetchFavorites(userId),
      fetchRecentlyPlayed(userId),
      fetchSettings(userId),
    ]);
  }

  Future<void> refreshAllData(String userId) async {
    await initializeUserData(userId);
  }
}