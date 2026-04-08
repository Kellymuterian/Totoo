import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:totoo/core/providers/core_providers.dart';
import 'package:totoo/core/theme/app_colors.dart';

/// A large, rounded button scaled by age group
class TotooButton extends ConsumerWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final Color? color;

  const TotooButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ageGroup = ref.watch(ageGroupProvider);
    final scale = ageGroup.buttonScale;

    return SizedBox(
      height: 56 * scale,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? AppColors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: 24 * scale,
            vertical: 12 * scale,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28 * scale),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: ageGroup.iconSize, color: Colors.white),
              if (ageGroup.showLabels) SizedBox(width: 8 * scale),
            ],
            if (ageGroup.showLabels)
              Text(
                label,
                style: TextStyle(
                  fontSize: ageGroup.fontSize,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
