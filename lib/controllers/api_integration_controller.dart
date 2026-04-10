import 'package:flutter/foundation.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';

enum ApiState { idle, loading, success, error }

class ApiIntegrationController extends ChangeNotifier {
  final AppApiRepository _repository;

  ApiIntegrationController({required AppApiRepository repository})
      : _repository = repository;

  ApiState _state = ApiState.idle;
  ApiState get state => _state;

  bool get isLoading => _state == ApiState.loading;
  bool get hasError => _state == ApiState.error;
  bool get isSuccess => _state == ApiState.success;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Map<String, dynamic>? _data;
  Map<String, dynamic>? get data => _data;

  List<dynamic>? _listData;
  List<dynamic>? get listData => _listData;

  void _setLoading() {
    _state = ApiState.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _setSuccess(dynamic responseData) {
    _state = ApiState.success;
    _errorMessage = null;
    if (responseData is Map<String, dynamic>) {
      _data = responseData;
      if (responseData['data'] is List) {
        _listData = responseData['data'];
      }
    } else if (responseData is List) {
      _listData = responseData;
    }
    notifyListeners();
  }

  void _setError(String message) {
    _state = ApiState.error;
    _errorMessage = message;
    notifyListeners();
  }

  void reset() {
    _state = ApiState.idle;
    _errorMessage = null;
    _data = null;
    _listData = null;
    notifyListeners();
  }

  Future<void> fetchRhymes({
    String? language,
    String? category,
    String? ageGroup,
    String? search,
    int? page,
    int? limit,
  }) async {
    _setLoading();
    try {
      final response = await _repository.fetchRhymes(
        language: language,
        category: category,
        ageGroup: ageGroup,
        search: search,
        page: page,
        limit: limit,
      );
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchTrendingRhymes({int? limit}) async {
    _setLoading();
    try {
      final response = await _repository.fetchTrendingRhymes(limit: limit);
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchRhymeById(String id) async {
    _setLoading();
    try {
      final response = await _repository.fetchRhymeById(id);
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchContent({
    String? language,
    String? category,
    String? ageGroup,
    String? search,
    int? page,
    int? limit,
  }) async {
    _setLoading();
    try {
      final response = await _repository.fetchContent(
        language: language,
        category: category,
        ageGroup: ageGroup,
        search: search,
        page: page,
        limit: limit,
      );
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchTrendingContent({int? limit}) async {
    _setLoading();
    try {
      final response = await _repository.fetchTrendingContent(limit: limit);
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchContentById(String id) async {
    _setLoading();
    try {
      final response = await _repository.fetchContentById(id);
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchUserByDeviceId(String deviceId) async {
    _setLoading();
    try {
      final response = await _repository.fetchUserByDeviceId(deviceId);
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> createUser({
    required String deviceId,
    required String role,
    Map<String, dynamic>? preferences,
    Map<String, dynamic>? usageLimits,
  }) async {
    _setLoading();
    try {
      final response = await _repository.createUser(
        deviceId: deviceId,
        role: role,
        preferences: preferences,
        usageLimits: usageLimits,
      );
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> updateUser({
    required String id,
    String? deviceId,
    String? role,
    Map<String, dynamic>? preferences,
    Map<String, dynamic>? usageLimits,
  }) async {
    _setLoading();
    try {
      final response = await _repository.updateUser(
        id: id,
        deviceId: deviceId,
        role: role,
        preferences: preferences,
        usageLimits: usageLimits,
      );
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchFavoritesByUserId(String userId) async {
    _setLoading();
    try {
      final response = await _repository.fetchFavoritesByUserId(userId);
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> createFavorite({
    required String userId,
    required String contentId,
    required String contentType,
  }) async {
    _setLoading();
    try {
      final response = await _repository.createFavorite(
        userId: userId,
        contentId: contentId,
        contentType: contentType,
      );
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> deleteFavoriteById(String id) async {
    _setLoading();
    try {
      final response = await _repository.deleteFavoriteById(id);
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> deleteFavoriteByUserAndContent({
    required String userId,
    required String contentId,
  }) async {
    _setLoading();
    try {
      final response = await _repository.deleteFavoriteByUserAndContent(
        userId: userId,
        contentId: contentId,
      );
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchSettingsByUserId(String userId) async {
    _setLoading();
    try {
      final response = await _repository.fetchSettingsByUserId(userId);
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> createSettings({
    required String userId,
    String? language,
    Map<String, dynamic>? usageTimeLimits,
    Map<String, dynamic>? parentalControls,
  }) async {
    _setLoading();
    try {
      final response = await _repository.createSettings(
        userId: userId,
        language: language,
        usageTimeLimits: usageTimeLimits,
        parentalControls: parentalControls,
      );
      _setSuccess(response);
    } catch (e) {
      _setError(e.toString());
    }
  }
}