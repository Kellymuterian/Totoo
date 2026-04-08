import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:totoo/core/providers/core_providers.dart';
import 'package:totoo/core/routing/app_router.dart';
import 'package:totoo/core/theme/app_colors.dart';
import 'package:totoo/shared/widgets/totoo_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ageGroup = ref.watch(ageGroupProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi there! ${ageGroup.emoji}',
                          style: TextStyle(
                            fontSize: ageGroup.fontSize + 8,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'What do you want to do today?',
                          style: TextStyle(
                            fontSize: ageGroup.fontSize - 2,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Settings / age toggle
                  IconButton(
                    onPressed: () => _showSettings(context, ref),
                    icon: const Icon(Icons.settings_rounded),
                    color: AppColors.textSecondary,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // World cards
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.85,
                  children: [
                    _WorldCard(
                      title: 'Create',
                      subtitle: 'Draw & Tell Stories',
                      icon: Icons.palette_rounded,
                      color: AppColors.primary,
                      available: true,
                      onTap: () => context.push(AppRoutes.createWorld),
                    ),
                    _WorldCard(
                      title: 'Learn',
                      subtitle: 'Coming Soon',
                      icon: Icons.school_rounded,
                      color: AppColors.mint,
                      available: false,
                      onTap: () {},
                    ),
                    _WorldCard(
                      title: 'Play',
                      subtitle: 'Coming Soon',
                      icon: Icons.sports_esports_rounded,
                      color: AppColors.coral,
                      available: false,
                      onTap: () {},
                    ),
                    _WorldCard(
                      title: 'Grow',
                      subtitle: 'Coming Soon',
                      icon: Icons.emoji_nature_rounded,
                      color: AppColors.sunshine,
                      available: false,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSettings(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Settings',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.cake_rounded),
              title: const Text('Change Age Group'),
              subtitle: Text(ref.read(ageGroupProvider).label),
              onTap: () {
                Navigator.pop(context);
                context.go(AppRoutes.onboarding);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _WorldCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool available;
  final VoidCallback onTap;

  const _WorldCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.available,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TotooCard(
      onTap: available ? onTap : null,
      child: Opacity(
        opacity: available ? 1.0 : 0.5,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (!available) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Soon',
                  style: TextStyle(fontSize: 11, color: AppColors.textLight),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
