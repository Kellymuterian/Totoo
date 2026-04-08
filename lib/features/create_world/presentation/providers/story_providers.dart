import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:totoo/features/create_world/data/repositories/story_template_repository.dart';
import 'package:totoo/features/create_world/domain/entities/story_template.dart';

// Repository
final storyTemplateRepoProvider = Provider((ref) => StoryTemplateRepository());

// All templates
final allTemplatesProvider = Provider<List<StoryTemplate>>((ref) {
  return ref.watch(storyTemplateRepoProvider).getAll();
});

// Free templates only
final freeTemplatesProvider = Provider<List<StoryTemplate>>((ref) {
  return ref.watch(storyTemplateRepoProvider).getFree();
});

// Selected template
final selectedTemplateProvider = StateProvider<StoryTemplate?>((ref) => null);

// Story input fields
final storyCharacterProvider = StateProvider<String>((ref) => '');
final storyPlaceProvider = StateProvider<String>((ref) => '');
final storyActionProvider = StateProvider<String>((ref) => '');

// Content unlock state (stub for RevenueCat)
final unlockedContentProvider =
    StateNotifierProvider<UnlockedContentNotifier, Set<String>>((ref) {
  return UnlockedContentNotifier();
});

class UnlockedContentNotifier extends StateNotifier<Set<String>> {
  UnlockedContentNotifier() : super({});

  /// Stub: In production, this would call RevenueCat
  Future<bool> unlock(String contentId) async {
    // Simulate unlock — replace with RevenueCat integration
    await Future.delayed(const Duration(milliseconds: 500));
    state = {...state, contentId};
    return true;
  }

  bool isUnlocked(String contentId) => state.contains(contentId);
}
