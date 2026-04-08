import 'package:shared_preferences/shared_preferences.dart';
import 'package:totoo/core/constants/age_group.dart';
import 'package:totoo/core/constants/app_constants.dart';

/// Handles local storage operations via SharedPreferences
class LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  // Onboarding
  bool get isOnboardingComplete =>
      _prefs.getBool(AppConstants.keyOnboardingComplete) ?? false;

  Future<void> setOnboardingComplete() =>
      _prefs.setBool(AppConstants.keyOnboardingComplete, true);

  // Age group
  AgeGroup? get ageGroup {
    final value = _prefs.getString(AppConstants.keyAgeGroup);
    if (value == null) return null;
    return AgeGroup.values.firstWhere(
      (e) => e.name == value,
      orElse: () => AgeGroup.early,
    );
  }

  Future<void> setAgeGroup(AgeGroup group) =>
      _prefs.setString(AppConstants.keyAgeGroup, group.name);

  // User ID
  String? get userId => _prefs.getString(AppConstants.keyUserId);

  Future<void> setUserId(String id) =>
      _prefs.setString(AppConstants.keyUserId, id);

  Future<void> clear() => _prefs.clear();
}
