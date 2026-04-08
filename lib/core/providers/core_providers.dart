import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:totoo/core/constants/age_group.dart';
import 'package:totoo/core/services/local_storage_service.dart';
import 'package:totoo/core/services/supabase_service.dart';

/// SharedPreferences instance - must be overridden in main
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Override in ProviderScope');
});

/// Local storage service
final localStorageProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService(ref.watch(sharedPreferencesProvider));
});

/// Supabase service
final supabaseServiceProvider = Provider<SupabaseService>((ref) {
  return SupabaseService();
});

/// Current age group - reactive
final ageGroupProvider = StateNotifierProvider<AgeGroupNotifier, AgeGroup>((ref) {
  final storage = ref.watch(localStorageProvider);
  return AgeGroupNotifier(storage);
});

class AgeGroupNotifier extends StateNotifier<AgeGroup> {
  final LocalStorageService _storage;

  AgeGroupNotifier(this._storage) : super(_storage.ageGroup ?? AgeGroup.early);

  Future<void> setAgeGroup(AgeGroup group) async {
    await _storage.setAgeGroup(group);
    state = group;
  }
}

/// Onboarding completion state
final onboardingCompleteProvider = StateNotifierProvider<OnboardingNotifier, bool>((ref) {
  final storage = ref.watch(localStorageProvider);
  return OnboardingNotifier(storage);
});

class OnboardingNotifier extends StateNotifier<bool> {
  final LocalStorageService _storage;

  OnboardingNotifier(this._storage) : super(_storage.isOnboardingComplete);

  Future<void> complete() async {
    await _storage.setOnboardingComplete();
    state = true;
  }
}
