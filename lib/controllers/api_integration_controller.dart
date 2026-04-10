import 'package:flutter/foundation.dart';
import 'package:aarvik_app/core/network/api_client.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';
import 'package:aarvik_app/data/models/api_models.dart';
import 'package:aarvik_app/core/network/api_response.dart';

enum ApiState { idle, loading, loaded, error }

class ApiIntegrationController extends ChangeNotifier {
  final AppApiRepository _repository;

  ApiIntegrationController({AppApiRepository? repository})
      : _repository = repository ?? AppApiRepository(apiClient: ApiClient());

  ApiState _rhymesState = ApiState.idle;
  ApiState _trendingRhymesState = ApiState.idle;
  ApiState _contentState = ApiState.idle;
  ApiState _userState = ApiState.idle;
  ApiState _favoritesState = ApiState.idle;

  ApiState get rhymesState => _rhymesState;
  ApiState get trendingRhymesState => _trendingRhymesState;
  ApiState get contentState => _contentState;
  ApiState get userState => _userState;
  ApiState get favoritesState => _favoritesState;

  List<RhymeModel> _rhymes = [];
  List<RhymeModel> _trendingRhymes = [];
  List<ContentModel> _content = [];
  List<FavoriteModel> _favorites = [];
  UserModel? _currentUser;
  RhymeModel? _selectedRhyme;
  ContentModel? _selectedContent;

  List<RhymeModel> get rhymes => _rhymes;
  List<RhymeModel> get trendingRhymes => _trendingRhymes;
  List<ContentModel> get content => _content;
  List<FavoriteModel> get favorites => _favorites;
  UserModel? get currentUser => _currentUser;
  RhymeModel? get selectedRhyme => _selectedRhyme;
  ContentModel? get selectedContent => _selectedContent;

  PaginationModel? _rhymesPagination;
  PaginationModel? _contentPagination;

  PaginationModel? get rhymesPagination => _rhymesPagination;
  PaginationModel? get contentPagination => _contentPagination;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadRhymes({
    String? language,
    String? category,
    String? ageGroup,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    _rhymesState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchRhymes(
        language: language,
        category: category,
        ageGroup: ageGroup,
        search: search,
        page: page,
        limit: limit,
      );

      if (response.success && response.data != null) {
        if (page == 1) {
          _rhymes = response.data!.items;
        } else {
          _rhymes = [..._rhymes, ...response.data!.items];
        }
        _rhymesPagination = response.data!.pagination;
        _rhymesState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to load rhymes';
        _rhymesState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _rhymesState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> loadTrendingRhymes({int limit = 10}) async {
    _trendingRhymesState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchTrendingRhymes(limit: limit);

      if (response.success && response.data != null) {
        _trendingRhymes = response.data!;
        _trendingRhymesState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to load trending rhymes';
        _trendingRhymesState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _trendingRhymesState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> loadRhymeById(String id) async {
    _rhymesState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchRhymeById(id);

      if (response.success && response.data != null) {
        _selectedRhyme = response.data;
        _rhymesState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to load rhyme';
        _rhymesState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _rhymesState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> loadContent({
    String? language,
    String? category,
    String? ageGroup,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    _contentState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchContent(
        language: language,
        category: category,
        ageGroup: ageGroup,
        search: search,
        page: page,
        limit: limit,
      );

      if (response.success && response.data != null) {
        if (page == 1) {
          _content = response.data!.items;
        } else {
          _content = [..._content, ...response.data!.items];
        }
        _contentPagination = response.data!.pagination;
        _contentState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to load content';
        _contentState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _contentState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> loadContentById(String id) async {
    _contentState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchContentById(id);

      if (response.success && response.data != null) {
        _selectedContent = response.data;
        _contentState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to load content';
        _contentState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _contentState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> loadOrCreateUser(String deviceId) async {
    _userState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchUserByDeviceId(deviceId);

      if (response.success && response.data != null) {
        _currentUser = response.data;
        _userState = ApiState.loaded;
      } else {
        final createResponse = await _repository.createUser(
          deviceId: deviceId,
          role: 'user',
        );

        if (createResponse.success && createResponse.data != null) {
          _currentUser = createResponse.data;
          _userState = ApiState.loaded;
        } else {
          _errorMessage = createResponse.message ?? 'Failed to create user';
          _userState = ApiState.error;
        }
      }
    } catch (e) {
      _errorMessage = e.toString();
      _userState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> updateUserPreferences({
    String? language,
    String? theme,
    int? dailyMinutes,
    int? sessionMinutes,
  }) async {
    if (_currentUser == null) return;

    _userState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final preferences = <String, dynamic>{};
      if (language != null) preferences['language'] = language;
      if (theme != null) preferences['theme'] = theme;

      final usageLimits = <String, dynamic>{};
      if (dailyMinutes != null) usageLimits['dailyMinutes'] = dailyMinutes;
      if (sessionMinutes != null) usageLimits['sessionMinutes'] = sessionMinutes;

      final response = await _repository.updateUser(
        id: _currentUser!.id,
        preferences: preferences.isNotEmpty ? preferences : null,
        usageLimits: usageLimits.isNotEmpty ? usageLimits : null,
      );

      if (response.success && response.data != null) {
        _currentUser = response.data;
        _userState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to update user';
        _userState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _userState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> loadFavorites() async {
    if (_currentUser == null) return;

    _favoritesState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchFavoritesByUserId(_currentUser!.id);

      if (response.success && response.data != null) {
        _favorites = response.data!;
        _favoritesState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to load favorites';
        _favoritesState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _favoritesState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> addFavorite({
    required String itemId,
    required String itemType,
  }) async {
    if (_currentUser == null) return;

    _favoritesState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.createFavorite(
        userId: _currentUser!.id,
        itemId: itemId,
        itemType: itemType,
      );

      if (response.success && response.data != null) {
        _favorites = [..._favorites, response.data!];
        _favoritesState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to add favorite';
        _favoritesState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _favoritesState = ApiState.error;
    }

    notifyListeners();
  }

  Future<void> removeFavorite({
    required String itemId,
    required String itemType,
  }) async {
    if (_currentUser == null) return;

    _favoritesState = ApiState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.deleteFavorite(
        userId: _currentUser!.id,
        itemId: itemId,
        itemType: itemType,
      );

      if (response.success) {
        _favorites = _favorites.where((f) {
          if (itemType == 'rhyme') {
            return f.rhymeId != itemId;
          } else {
            return f.contentId != itemId;
          }
        }).toList();
        _favoritesState = ApiState.loaded;
      } else {
        _errorMessage = response.message ?? 'Failed to remove favorite';
        _favoritesState = ApiState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _favoritesState = ApiState.error;
    }

    notifyListeners();
  }

  bool isFavorite(String itemId, String itemType) {
    return _favorites.any((f) {
      if (itemType == 'rhyme') {
        return f.rhymeId == itemId;
      } else {
        return f.contentId == itemId;
      }
    });
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearSelectedRhyme() {
    _selectedRhyme = null;
    notifyListeners();
  }

  void clearSelectedContent() {
    _selectedContent = null;
    notifyListeners();
  }

  void reset() {
    _rhymes = [];
    _trendingRhymes = [];
    _content = [];
    _favorites = [];
    _currentUser = null;
    _selectedRhyme = null;
    _selectedContent = null;
    _rhymesPagination = null;
    _contentPagination = null;
    _errorMessage = null;
    _rhymesState = ApiState.idle;
    _trendingRhymesState = ApiState.idle;
    _contentState = ApiState.idle;
    _userState = ApiState.idle;
    _favoritesState = ApiState.idle;
    notifyListeners();
  }
}
