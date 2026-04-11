import 'package:flutter/foundation.dart';
import 'package:aarvik_app/data/models/settings_model.dart';
import 'package:aarvik_app/data/repositories/app_api_repository.dart';
import 'package:aarvik_app/core/network/api_exception.dart';
import 'package:aarvik_app/core/services/user_identity_service.dart';

enum SettingsLoadingState { idle, loading, loaded, error }

class SettingsProvider extends ChangeNotifier {
  final AppApiRepository _repository;

  SettingsProvider({AppApiRepository? repository})
      : _repository = repository ?? AppApiRepository();

  SettingsLoadingState _state = SettingsLoadingState.idle;
  SettingsLoadingState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  SettingsModel? _settings;
  SettingsModel? get settings => _settings;

  String get language => _settings?.language ?? 'English';
  int get ageGroup => _settings?.ageGroup ?? 2;
  int get usageTimeLimit => _settings?.usageTimeLimit ?? 30;
  bool get onboardingCompleted => _settings?.onboardingCompleted ?? false;

  Future<void> loadSettings() async {
    await fetchSettings();
  }

  Future<void> fetchSettings() async {
    _state = SettingsLoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final userId = await UserIdentityService.getUserId();
      _settings = await _repository.fetchSettings(userId);
      _state = SettingsLoadingState.loaded;
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        _settings = null;
        _state = SettingsLoadingState.loaded;
      } else {
        _errorMessage = e.message;
        _state = SettingsLoadingState.error;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _state = SettingsLoadingState.error;
    }
    notifyListeners();
  }

  Future<void> createSettings({
    String? language,
    int? ageGroup,
    int? usageTimeLimit,
    bool? onboardingCompleted,
  }) async {
    try {
      final userId = await UserIdentityService.getUserId();
      final newSettings = SettingsModel(
        userId: userId,
        language: language ?? 'English',
        ageGroup: ageGroup ?? 2,
        usageTimeLimit: usageTimeLimit ?? 30,
        onboardingCompleted: onboardingCompleted ?? false,
      );
      _settings = await _repository.createSettings(newSettings);
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to create settings: $e');
    }
  }

  Future<void> updateSettings({
    String? language,
    int? ageGroup,
    int? usageTimeLimit,
    bool? onboardingCompleted,
  }) async {
    try {
      final userId = await UserIdentityService.getUserId();
      final updates = <String, dynamic>{};
      if (language != null) updates['language'] = language;
      if (ageGroup != null) updates['ageGroup'] = ageGroup;
      if (usageTimeLimit != null) updates['usageTimeLimit'] = usageTimeLimit;
      if (onboardingCompleted != null) updates['onboardingCompleted'] = onboardingCompleted;
      
      if (updates.isNotEmpty) {
        _settings = await _repository.updateSettings(userId, updates);
        notifyListeners();
      }
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to update settings: $e');
    }
  }

  Future<void> setLanguage(String language) async {
    await updateSettings(language: language);
  }

  Future<void> setAgeGroup(int ageGroup) async {
    await updateSettings(ageGroup: ageGroup);
  }

  Future<void> setUsageTimeLimit(int minutes) async {
    await updateSettings(usageTimeLimit: minutes);
  }

  Future<void> completeOnboarding() async {
    await updateSettings(onboardingCompleted: true);
  }

  Future<void> resetSettings() async {
    try {
      final userId = await UserIdentityService.getUserId();
      await _repository.deleteSettings(userId);
      _settings = null;
      notifyListeners();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to reset settings: $e');
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}