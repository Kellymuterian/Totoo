import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:totoo/core/constants/app_constants.dart';
import 'package:totoo/features/create_world/data/repositories/drawing_repository.dart';
import 'package:totoo/features/create_world/domain/entities/drawing_stroke.dart';

// Drawing repository
final drawingRepositoryProvider = Provider((ref) => DrawingRepository());

// Drawing state
final drawingProvider =
    StateNotifierProvider<DrawingNotifier, DrawingState>((ref) {
  return DrawingNotifier();
});

class DrawingState {
  final List<DrawingStroke> strokes;
  final DrawingStroke? currentStroke;
  final Color selectedColor;
  final double brushSize;
  final bool isSaving;
  final String? lastSavedPath;

  const DrawingState({
    this.strokes = const [],
    this.currentStroke,
    this.selectedColor = Colors.black,
    this.brushSize = AppConstants.defaultBrushSize,
    this.isSaving = false,
    this.lastSavedPath,
  });

  DrawingState copyWith({
    List<DrawingStroke>? strokes,
    DrawingStroke? currentStroke,
    bool clearCurrentStroke = false,
    Color? selectedColor,
    double? brushSize,
    bool? isSaving,
    String? lastSavedPath,
  }) {
    return DrawingState(
      strokes: strokes ?? this.strokes,
      currentStroke: clearCurrentStroke ? null : (currentStroke ?? this.currentStroke),
      selectedColor: selectedColor ?? this.selectedColor,
      brushSize: brushSize ?? this.brushSize,
      isSaving: isSaving ?? this.isSaving,
      lastSavedPath: lastSavedPath ?? this.lastSavedPath,
    );
  }
}

class DrawingNotifier extends StateNotifier<DrawingState> {
  DrawingNotifier() : super(const DrawingState());

  void startStroke(Offset position) {
    final stroke = DrawingStroke(
      points: [DrawingPoint(position.dx, position.dy)],
      strokeWidth: state.brushSize,
      colorValue: state.selectedColor.toARGB32(),
    );
    state = state.copyWith(currentStroke: stroke);
  }

  void addPoint(Offset position) {
    final current = state.currentStroke;
    if (current == null) return;

    final updatedPoints = [
      ...current.points,
      DrawingPoint(position.dx, position.dy),
    ];
    final updatedStroke = DrawingStroke(
      points: updatedPoints,
      strokeWidth: current.strokeWidth,
      colorValue: current.colorValue,
    );
    state = state.copyWith(currentStroke: updatedStroke);
  }

  void endStroke() {
    final current = state.currentStroke;
    if (current == null) return;

    state = state.copyWith(
      strokes: [...state.strokes, current],
      clearCurrentStroke: true,
    );
  }

  void selectColor(Color color) {
    state = state.copyWith(selectedColor: color);
  }

  void setBrushSize(double size) {
    state = state.copyWith(
      brushSize: size.clamp(AppConstants.minBrushSize, AppConstants.maxBrushSize),
    );
  }

  void clearCanvas() {
    state = const DrawingState();
  }

  void undo() {
    if (state.strokes.isEmpty) return;
    final strokes = [...state.strokes]..removeLast();
    state = state.copyWith(strokes: strokes);
  }

  void setSaving(bool saving) {
    state = state.copyWith(isSaving: saving);
  }

  void setSavedPath(String path) {
    state = state.copyWith(lastSavedPath: path, isSaving: false);
  }
}
