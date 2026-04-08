import 'package:flutter/material.dart';
import 'package:totoo/core/theme/app_colors.dart';

/// Overlay for locked content with unlock button stub
class LockedOverlay extends StatelessWidget {
  final VoidCallback onUnlockTap;
  final String label;

  const LockedOverlay({
    super.key,
    required this.onUnlockTap,
    this.label = 'Unlock',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lockedOverlay,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.lock_rounded,
              color: Colors.white,
              size: 40,
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: onUnlockTap,
              icon: const Icon(Icons.star_rounded, size: 20),
              label: Text(label),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.sunshine,
                foregroundColor: AppColors.textPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
