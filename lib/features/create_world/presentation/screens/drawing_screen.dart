import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:totoo/core/constants/app_constants.dart';
import 'package:totoo/core/providers/core_providers.dart';
import 'package:totoo/core/theme/app_colors.dart';
import 'package:totoo/features/create_world/domain/entities/drawing_stroke.dart';
import 'package:totoo/features/create_world/presentation/providers/drawing_providers.dart';

class DrawingScreen extends ConsumerWidget {
  const DrawingScreen({super.key});

  static final _repaintBoundaryKey = GlobalKey();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final drawingState = ref.watch(drawingProvider);
    final ageGroup = ref.watch(ageGroupProvider);
    final notifier = ref.read(drawingProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Draw'),
        actions: [
          // Undo
          IconButton(
            onPressed: drawingState.strokes.isEmpty ? null : notifier.undo,
            icon: Icon(Icons.undo_rounded, size: ageGroup.iconSize * 0.8),
            tooltip: 'Undo',
          ),
          // Clear
          IconButton(
            onPressed:
                drawingState.strokes.isEmpty ? null : notifier.clearCanvas,
            icon: Icon(Icons.delete_outline_rounded,
                size: ageGroup.iconSize * 0.8),
            tooltip: 'Clear',
          ),
          // Save
          IconButton(
            onPressed: drawingState.isSaving
                ? null
                : () => _saveDrawing(context, ref),
            icon: drawingState.isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(Icons.save_rounded, size: ageGroup.iconSize * 0.8),
            tooltip: 'Save',
          ),
        ],
      ),
      body: Column(
        children: [
          // Canvas
          Expanded(
            child: RepaintBoundary(
              key: _repaintBoundaryKey,
              child: GestureDetector(
                onPanStart: (d) => notifier.startStroke(d.localPosition),
                onPanUpdate: (d) => notifier.addPoint(d.localPosition),
                onPanEnd: (_) => notifier.endStroke(),
                child: CustomPaint(
                  painter: _DrawingPainter(
                    strokes: drawingState.strokes,
                    currentStroke: drawingState.currentStroke,
                  ),
                  size: Size.infinite,
                ),
              ),
            ),
          ),

          // Toolbar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Brush size slider
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: drawingState.selectedColor,
                    ),
                    Expanded(
                      child: Slider(
                        value: drawingState.brushSize,
                        min: AppConstants.minBrushSize,
                        max: AppConstants.maxBrushSize,
                        activeColor: drawingState.selectedColor,
                        onChanged: notifier.setBrushSize,
                      ),
                    ),
                    Icon(
                      Icons.circle,
                      size: 24,
                      color: drawingState.selectedColor,
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Color palette
                SizedBox(
                  height: ageGroup.iconSize + 8,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: AppColors.drawingPalette.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final color = AppColors.drawingPalette[index];
                      final isSelected = drawingState.selectedColor == color;
                      return GestureDetector(
                        onTap: () => notifier.selectColor(color),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          width: ageGroup.iconSize,
                          height: ageGroup.iconSize,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.textPrimary
                                  : Colors.transparent,
                              width: 3,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: color.withValues(alpha: 0.5),
                                      blurRadius: 8,
                                    )
                                  ]
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveDrawing(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(drawingProvider.notifier);
    final repo = ref.read(drawingRepositoryProvider);

    notifier.setSaving(true);
    final path = await repo.saveDrawing(_repaintBoundaryKey);

    if (path != null) {
      notifier.setSavedPath(path);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Drawing saved! 🎉'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } else {
      notifier.setSaving(false);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not save drawing'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}

class _DrawingPainter extends CustomPainter {
  final List<DrawingStroke> strokes;
  final DrawingStroke? currentStroke;

  _DrawingPainter({required this.strokes, this.currentStroke});

  @override
  void paint(Canvas canvas, Size size) {
    // White background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = Colors.white,
    );

    for (final stroke in [...strokes, if (currentStroke != null) currentStroke!]) {
      if (stroke.points.length < 2) continue;

      final paint = Paint()
        ..color = Color(stroke.colorValue)
        ..strokeWidth = stroke.strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;

      final path = Path();
      path.moveTo(stroke.points.first.x, stroke.points.first.y);

      for (int i = 1; i < stroke.points.length; i++) {
        final p0 = stroke.points[i - 1];
        final p1 = stroke.points[i];
        final midX = (p0.x + p1.x) / 2;
        final midY = (p0.y + p1.y) / 2;
        path.quadraticBezierTo(p0.x, p0.y, midX, midY);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DrawingPainter oldDelegate) => true;
}
