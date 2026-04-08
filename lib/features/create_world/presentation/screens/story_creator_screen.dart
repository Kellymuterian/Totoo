import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:totoo/core/providers/core_providers.dart';
import 'package:totoo/core/routing/app_router.dart';
import 'package:totoo/core/theme/app_colors.dart';
import 'package:totoo/features/create_world/domain/entities/story_template.dart';
import 'package:totoo/features/create_world/presentation/providers/story_providers.dart';
import 'package:totoo/shared/widgets/locked_overlay.dart';
import 'package:totoo/shared/widgets/totoo_card.dart';

class StoryCreatorScreen extends ConsumerStatefulWidget {
  const StoryCreatorScreen({super.key});

  @override
  ConsumerState<StoryCreatorScreen> createState() => _StoryCreatorScreenState();
}

class _StoryCreatorScreenState extends ConsumerState<StoryCreatorScreen> {
  final _characterController = TextEditingController();
  final _placeController = TextEditingController();
  final _actionController = TextEditingController();

  @override
  void dispose() {
    _characterController.dispose();
    _placeController.dispose();
    _actionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final templates = ref.watch(allTemplatesProvider);
    final selectedTemplate = ref.watch(selectedTemplateProvider);
    final ageGroup = ref.watch(ageGroupProvider);
    final unlockedContent = ref.watch(unlockedContentProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Story Creator')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Step 1: Choose template
            Text(
              'Pick a Story',
              style: TextStyle(
                fontSize: ageGroup.fontSize + 2,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: templates.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final template = templates[index];
                  final isSelected = selectedTemplate?.id == template.id;
                  final isLocked =
                      !template.isFree && !unlockedContent.contains(template.id);

                  return _TemplateCard(
                    template: template,
                    isSelected: isSelected,
                    isLocked: isLocked,
                    onTap: () {
                      if (isLocked) return;
                      ref.read(selectedTemplateProvider.notifier).state = template;
                    },
                    onUnlock: () => _handleUnlock(template.id),
                  );
                },
              ),
            ),

            if (selectedTemplate != null) ...[
              const SizedBox(height: 32),

              // Step 2: Fill in details
              Text(
                'Your Story Details',
                style: TextStyle(
                  fontSize: ageGroup.fontSize + 2,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              _StoryInput(
                label: 'Character Name',
                hint: 'e.g., Luna the Cat',
                emoji: '🧑',
                controller: _characterController,
                onChanged: (v) =>
                    ref.read(storyCharacterProvider.notifier).state = v,
              ),
              const SizedBox(height: 12),

              _StoryInput(
                label: 'Place',
                hint: 'e.g., Rainbow Mountain',
                emoji: '🏔️',
                controller: _placeController,
                onChanged: (v) =>
                    ref.read(storyPlaceProvider.notifier).state = v,
              ),
              const SizedBox(height: 12),

              _StoryInput(
                label: 'Action',
                hint: 'e.g., dance with butterflies',
                emoji: '⚡',
                controller: _actionController,
                onChanged: (v) =>
                    ref.read(storyActionProvider.notifier).state = v,
              ),

              const SizedBox(height: 32),

              // Generate button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: _canGenerate ? () => _generateStory(context) : null,
                  icon: const Icon(Icons.auto_awesome_rounded),
                  label: Text(
                    'Create Story!',
                    style: TextStyle(fontSize: ageGroup.fontSize),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  bool get _canGenerate {
    return _characterController.text.trim().isNotEmpty &&
        _placeController.text.trim().isNotEmpty &&
        _actionController.text.trim().isNotEmpty;
  }

  void _generateStory(BuildContext context) {
    final template = ref.read(selectedTemplateProvider);
    if (template == null) return;

    final story = template.generate(
      character: _characterController.text.trim(),
      place: _placeController.text.trim(),
      action: _actionController.text.trim(),
    );

    context.push(AppRoutes.storyPreview, extra: {
      'story': story,
      'title': template.title,
    });
  }

  Future<void> _handleUnlock(String templateId) async {
    // Stub: show dialog explaining this would trigger a purchase
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Unlock Template'),
        content: const Text(
          'This template will be available after purchase.\n\n'
          '(Purchase integration coming soon!)',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Unlock (Demo)'),
          ),
        ],
      ),
    );

    if (result == true) {
      await ref.read(unlockedContentProvider.notifier).unlock(templateId);
    }
  }
}

class _TemplateCard extends StatelessWidget {
  final StoryTemplate template;
  final bool isSelected;
  final bool isLocked;
  final VoidCallback onTap;
  final VoidCallback onUnlock;

  const _TemplateCard({
    required this.template,
    required this.isSelected,
    required this.isLocked,
    required this.onTap,
    required this.onUnlock,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Stack(
        children: [
          TotooCard(
            onTap: isLocked ? null : onTap,
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.1)
                : AppColors.surface,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  template.iconEmoji,
                  style: const TextStyle(fontSize: 36),
                ),
                const SizedBox(height: 8),
                Text(
                  template.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? AppColors.primary : AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                if (isSelected)
                  const Icon(Icons.check_circle_rounded,
                      color: AppColors.primary, size: 18),
              ],
            ),
          ),
          if (isLocked)
            Positioned.fill(
              child: LockedOverlay(
                onUnlockTap: onUnlock,
                label: 'Unlock',
              ),
            ),
        ],
      ),
    );
  }
}

class _StoryInput extends StatelessWidget {
  final String label;
  final String hint;
  final String emoji;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _StoryInput({
    required this.label,
    required this.hint,
    required this.emoji,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(
        labelText: '$emoji $label',
        hintText: hint,
      ),
    );
  }
}
