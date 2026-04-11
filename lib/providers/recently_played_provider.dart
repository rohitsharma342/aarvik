import 'package:flutter/foundation.dart';
import 'package:aarvik_app/data/models/content_model.dart';
import 'package:aarvik_app/data/models/recently_played_model.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';
import 'package:aarvik_app/core/network/api_exception.dart';
import 'package:aarvik_app/core/services/user_identity_service.dart';

enum RecentlyPlayedLoadingState { idle, loading, loaded, error }

class RecentlyPlayedProvider extends ChangeNotifier {
  final AppApiRepository _repository;

  RecentlyPlayedProvider({AppApiRepository? repository})
      : _repository = repository ?? AppApiRepository();

  RecentlyPlayedLoadingState _state = RecentlyPlayedLoadingState.idle;
  RecentlyPlayedLoadingState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<RecentlyPlayedModel> _recentlyPlayed = [];
  List<RecentlyPlayedModel> get recentlyPlayed => _recentlyPlayed;

  List<ContentModel> _recentlyPlayedContent = [];
  List<ContentModel> get recentlyPlayedContent => _recentlyPlayedContent;

  Future<void> fetchRecentlyPlayed({int? limit}) async {
    _state = RecentlyPlayedLoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final userId = await UserIdentityService.getUserId();
      final response = await _repository.fetchRecentlyPlayed(userId, limit: limit);
      _recentlyPlayed = response.recentlyPlayed;
      _recentlyPlayedContent = response.content;
      _state = RecentlyPlayedLoadingState.loaded;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _state = RecentlyPlayedLoadingState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _state = RecentlyPlayedLoadingState.error;
    }
    notifyListeners();
  }

  Future<void> addRecentlyPlayed(String contentId, {ContentModel? content}) async {
    try {
      final userId = await UserIdentityService.getUserId();
      final item = await _repository.addRecentlyPlayed(userId, contentId);
      _recentlyPlayed.removeWhere((r) => r.contentId == contentId);
      _recentlyPlayed.insert(0, item);
      if (content != null) {
        _recentlyPlayedContent.removeWhere((c) => c.id == contentId);
        _recentlyPlayedContent.insert(0, content);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to add recently played: $e');
    }
  }

  Future<void> clearRecentlyPlayed() async {
    try {
      final userId = await UserIdentityService.getUserId();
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

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}