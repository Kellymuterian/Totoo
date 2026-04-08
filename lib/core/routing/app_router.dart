import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:totoo/core/providers/core_providers.dart';
import 'package:totoo/features/create_world/presentation/screens/create_world_screen.dart';
import 'package:totoo/features/create_world/presentation/screens/drawing_screen.dart';
import 'package:totoo/features/create_world/presentation/screens/story_creator_screen.dart';
import 'package:totoo/features/create_world/presentation/screens/story_preview_screen.dart';
import 'package:totoo/features/home/presentation/screens/home_screen.dart';
import 'package:totoo/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:totoo/features/splash/presentation/screens/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const createWorld = '/create-world';
  static const drawing = '/create-world/drawing';
  static const storyCreator = '/create-world/story-creator';
  static const storyPreview = '/create-world/story-preview';
}

final routerProvider = Provider<GoRouter>((ref) {
  final onboardingComplete = ref.watch(onboardingCompleteProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.createWorld,
        builder: (context, state) => const CreateWorldScreen(),
      ),
      GoRoute(
        path: AppRoutes.drawing,
        builder: (context, state) => const DrawingScreen(),
      ),
      GoRoute(
        path: AppRoutes.storyCreator,
        builder: (context, state) => const StoryCreatorScreen(),
      ),
      GoRoute(
        path: AppRoutes.storyPreview,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return MaterialPage(
            child: StoryPreviewScreen(
              story: extra?['story'] as String? ?? '',
              title: extra?['title'] as String? ?? '',
            ),
          );
        },
      ),
    ],
    redirect: (context, state) {
      final isSplash = state.matchedLocation == AppRoutes.splash;
      if (isSplash) return null; // Let splash handle its own redirect

      final isOnboarding = state.matchedLocation == AppRoutes.onboarding;
      if (!onboardingComplete && !isOnboarding) {
        return AppRoutes.onboarding;
      }
      return null;
    },
  );
});
