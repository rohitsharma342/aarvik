import 'package:flutter/material.dart';
import '../data/models/user_preferences.dart';
import '../data/models/content_item.dart';
import '../data/static_data.dart';
import '../utils/storage_helper.dart';

class AppController extends ChangeNotifier {
  UserPreferences _preferences = UserPreferences();
  List<String> _recentlyPlayed = [];
  int _selectedTabIndex = 0;
  String _searchQuery = '';
  bool _isLoading = true;

  UserPreferences get preferences => _preferences;
  List<String> get recentlyPlayed => _recentlyPlayed;
  int get selectedTabIndex => _selectedTabIndex;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  AppController() {
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    _isLoading = true;
    notifyListeners();

    _preferences = await StorageHelper.loadPreferences();
    _recentlyPlayed = await StorageHelper.loadRecentlyPlayed();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateLanguage(String language) async {
    _preferences = _preferences.copyWith(language: language);
    await StorageHelper.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> updateAgeGroup(int ageGroup) async {
    _preferences = _preferences.copyWith(ageGroup: ageGroup);
    await StorageHelper.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> updateUsageTimeLimit(int minutes) async {
    _preferences = _preferences.copyWith(usageTimeLimit: minutes);
    await StorageHelper.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _preferences = _preferences.copyWith(onboardingCompleted: true);
    await StorageHelper.savePreferences(_preferences);
    notifyListeners();
  }

  void setSelectedTab(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> addToRecentlyPlayed(String contentId) async {
    _recentlyPlayed.remove(contentId);
    _recentlyPlayed.insert(0, contentId);
    if (_recentlyPlayed.length > 10) {
      _recentlyPlayed = _recentlyPlayed.sublist(0, 10);
    }
    await StorageHelper.saveRecentlyPlayed(_recentlyPlayed);
    notifyListeners();
  }

  List<ContentItem> getRecentlyPlayedItems() {
    return _recentlyPlayed
        .map((id) => StaticData.allContent.firstWhere(
              (item) => item.id == id,
              orElse: () => StaticData.allContent.first,
            ))
        .where((item) => StaticData.allContent.any((i) => i.id == item.id))
        .toList();
  }

  Future<void> resetData() async {
    _preferences = UserPreferences();
    _recentlyPlayed = [];
    await StorageHelper.clearAll();
    notifyListeners();
  }
}