import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:totoo/core/constants/age_group.dart';
import 'package:totoo/core/providers/core_providers.dart';
import 'package:totoo/core/routing/app_router.dart';
import 'package:totoo/core/theme/app_colors.dart';
import 'package:totoo/shared/widgets/totoo_card.dart';

class CreateWorldScreen extends ConsumerWidget {
  const CreateWorldScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ageGroup = ref.watch(ageGroupProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create World'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go(AppRoutes.home),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (ageGroup.showLabels) ...[
                const Text(
                  'What would you like to create?',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Drawing option
              _CreateOption(
                title: 'Draw',
                subtitle: 'Paint and draw with colors!',
                icon: Icons.brush_rounded,
                color: AppColors.coral,
                emoji: '🎨',
                onTap: () => context.push(AppRoutes.drawing),
                ageGroup: ageGroup,
              ),

              const SizedBox(height: 16),

              // Story option
              _CreateOption(
                title: 'Story',
                subtitle: 'Create your own stories!',
                icon: Icons.auto_stories_rounded,
                color: AppColors.primary,
                emoji: '📖',
                onTap: () => context.push(AppRoutes.storyCreator),
                ageGroup: ageGroup,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreateOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String emoji;
  final VoidCallback onTap;
  final AgeGroup ageGroup;

  const _CreateOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.emoji,
    required this.onTap,
    required this.ageGroup,
  });

  @override
  Widget build(BuildContext context) {
    return TotooCard(
      onTap: onTap,
      padding: EdgeInsets.all(ageGroup.buttonScale * 16.0),
      child: Row(
        children: [
          Container(
            width: 64.0 * ageGroup.buttonScale,
            height: 64.0 * ageGroup.buttonScale,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                emoji,
                style: TextStyle(fontSize: 28.0 * ageGroup.buttonScale),
              ),
            ),
          ),
          SizedBox(width: 16.0 * ageGroup.buttonScale),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: ageGroup.fontSize + 2,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (ageGroup.showLabels) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: ageGroup.fontSize - 4,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppColors.textLight,
            size: (ageGroup.iconSize * 0.6).toDouble(),
          ),
        ],
      ),
    );
  }
}
