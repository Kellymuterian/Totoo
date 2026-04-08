import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Handles saving drawings to local storage
class DrawingRepository {
  static const _uuid = Uuid();

  /// Saves a drawing from a RepaintBoundary key and returns the file path
  Future<String?> saveDrawing(GlobalKey repaintBoundaryKey) async {
    try {
      final boundary = repaintBoundaryKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) return null;

      final image = await boundary.toImage(pixelRatio: 2.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return null;

      final bytes = byteData.buffer.asUint8List();
      final dir = await getApplicationDocumentsDirectory();
      final drawingsDir = Directory('${dir.path}/drawings');
      if (!await drawingsDir.exists()) {
        await drawingsDir.create(recursive: true);
      }

      final fileName = 'drawing_${_uuid.v4()}.png';
      final file = File('${drawingsDir.path}/$fileName');
      await file.writeAsBytes(bytes);

      return file.path;
    } catch (e) {
      debugPrint('Error saving drawing: $e');
      return null;
    }
  }

  /// Returns list of saved drawing file paths
  Future<List<String>> getSavedDrawings() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final drawingsDir = Directory('${dir.path}/drawings');
      if (!await drawingsDir.exists()) return [];

      final files = await drawingsDir
          .list()
          .where((f) => f.path.endsWith('.png'))
          .map((f) => f.path)
          .toList();
      return files;
    } catch (e) {
      return [];
    }
  }
}
