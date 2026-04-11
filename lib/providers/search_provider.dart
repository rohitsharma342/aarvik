import 'package:flutter/foundation.dart';
import 'package:aarvik_app/data/models/content_model.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';
import 'package:aarvik_app/core/network/api_exception.dart';

enum SearchLoadingState { idle, loading, loaded, error }

class SearchProvider extends ChangeNotifier {
  final AppApiRepository _repository;

  SearchProvider({AppApiRepository? repository})
      : _repository = repository ?? AppApiRepository();

  SearchLoadingState _state = SearchLoadingState.idle;
  SearchLoadingState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<ContentModel> _searchResults = [];
  List<ContentModel> get searchResults => _searchResults;

  String _lastQuery = '';
  String get lastQuery => _lastQuery;

  String? _selectedCategory;
  String? get selectedCategory => _selectedCategory;

  String? _selectedLanguage;
  String? get selectedLanguage => _selectedLanguage;

  Future<void> search({
    String? query,
    String? category,
    String? language,
    int? limit,
    int? skip,
  }) async {
    _state = SearchLoadingState.loading;
    _errorMessage = null;
    _lastQuery = query ?? '';
    _selectedCategory = category;
    _selectedLanguage = language;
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
      _state = SearchLoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _state = SearchLoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _state = SearchLoadingState.error;
    }
    notifyListeners();
  }

  void setCategory(String? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setLanguage(String? language) {
    _selectedLanguage = language;
    notifyListeners();
  }

  void clearSearch() {
    _searchResults = [];
    _lastQuery = '';
    _selectedCategory = null;
    _selectedLanguage = null;
    _state = SearchLoadingState.idle;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}