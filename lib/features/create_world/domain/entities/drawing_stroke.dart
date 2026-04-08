/// Represents a single drawing stroke
class DrawingStroke {
  final List<DrawingPoint> points;
  final double strokeWidth;
  final int colorValue;

  const DrawingStroke({
    required this.points,
    required this.strokeWidth,
    required this.colorValue,
  });
}

class DrawingPoint {
  final double x;
  final double y;

  const DrawingPoint(this.x, this.y);
}
