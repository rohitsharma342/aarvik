import 'package:flutter/foundation.dart';
import 'package:aarvik_app/data/models/content_model.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';
import 'package:aarvik_app/core/network/api_exception.dart';
import 'package:aarvik_app/data/api_content_mapper.dart';

enum ContentLoadingState { idle, loading, loaded, error }

class ContentProvider extends ChangeNotifier {
  final AppApiRepository _repository;

  ContentProvider({AppApiRepository? repository})
      : _repository = repository ?? AppApiRepository();

  ContentLoadingState _state = ContentLoadingState.idle;
  ContentLoadingState get state => _state;

  bool get isLoading => _state == ContentLoadingState.loading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  String? get error => _errorMessage;

  List<ContentModel> _allContent = [];
  List<ContentModel> get allContent => _allContent;

  List<ContentModel> _trendingContent = [];
  List<ContentModel> get trendingContent => _trendingContent;

  Map<String, List<ContentModel>> _categoryContent = {};
  Map<String, List<ContentModel>> get categoryContent => _categoryContent;

  ContentModel? _selectedContent;
  ContentModel? get selectedContent => _selectedContent;

  final Map<String, ContentModel> _contentCache = {};

  Future<void> loadAllContent() async {
    await fetchAllContent();
  }

  Future<void> loadTrendingContent({int? limit}) async {
    await fetchTrendingContent(limit: limit);
  }

  Future<void> fetchAllContent({
    String? category,
    String? language,
    int? limit,
    int? skip,
  }) async {
    _state = ContentLoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.fetchContent(
        category: category,
        language: language,
        limit: limit,
        skip: skip,
      );
      _allContent = response.data;
      for (final content in _allContent) {
        _contentCache[content.id] = content;
      }
      _categoryContent = ApiContentMapper.groupContentByCategory(_allContent);
      _state = ContentLoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _state = ContentLoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _state = ContentLoadingState.error;
    }
    notifyListeners();
  }

  Future<void> fetchTrendingContent({int? limit}) async {
    try {
      final response = await _repository.fetchTrendingContent(limit: limit);
      _trendingContent = response.data;
      for (final content in _trendingContent) {
        _contentCache[content.id] = content;
      }
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to fetch trending: $e');
    }
  }

  Future<void> fetchContentByCategory(String category, {int? limit, int? skip}) async {
    try {
      final response = await _repository.fetchContentByCategory(
        category,
        limit: limit,
        skip: skip,
      );
      _categoryContent[category] = response.data;
      for (final content in response.data) {
        _contentCache[content.id] = content;
      }
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to fetch category content: $e');
    }
  }

  Future<ContentModel?> fetchContentById(String id) async {
    if (_contentCache.containsKey(id)) {
      _selectedContent = _contentCache[id];
      notifyListeners();
      return _selectedContent;
    }

    try {
      final content = await _repository.fetchContentById(id);
      _contentCache[id] = content;
      _selectedContent = content;
      notifyListeners();
      return content;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return null;
    } catch (e) {
      debugPrint('Failed to fetch content by id: $e');
      return null;
    }
  }

  Future<void> playContent(String contentId) async {
    await incrementPlayCount(contentId);
  }

  Future<void> incrementPlayCount(String contentId) async {
    try {
      final updatedContent = await _repository.incrementPlayCount(contentId);
      _contentCache[contentId] = updatedContent;
      if (_selectedContent?.id == contentId) {
        _selectedContent = updatedContent;
      }
      final index = _allContent.indexWhere((c) => c.id == contentId);
      if (index != -1) {
        _allContent[index] = updatedContent;
      }
      final trendingIndex = _trendingContent.indexWhere((c) => c.id == contentId);
      if (trendingIndex != -1) {
        _trendingContent[trendingIndex] = updatedContent;
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to increment play count: $e');
    }
  }

  ContentModel? getContentFromCache(String id) {
    return _contentCache[id];
  }

  List<ContentModel> getContentForCategory(String category) {
    return _categoryContent[category] ?? [];
  }

  void clearSelectedContent() {
    _selectedContent = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}