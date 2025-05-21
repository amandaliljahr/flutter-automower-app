import 'package:flutter/material.dart';
import '../models/position_point.dart';

// A widget that visualizes the mower's path on a canvas.
// 
// Takes a list of [PositionPoint] objects that define the path
// and renders them as a connected green line. If any of the points
// indicate a collision, it draws a red dot at that location.
class PathVisualizationWidget extends StatelessWidget {
  // The list of positions (with optional collision flags) to draw
  final List<PositionPoint> path;

  const PathVisualizationWidget({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      // Defines the fixed canvas size for the drawing area
      size: const Size(300, 300),
      // Assigns a custom painter that will draw the path and collision points
      painter: PathPainter(path),
    );
  }
}

// Handles the actual drawing logic for the path and collisions.
class PathPainter extends CustomPainter {
  final List<PositionPoint> path;

  PathPainter(this.path);

  @override
  void paint(Canvas canvas, Size size) {
    // Paint configuration for the path (a green stroked line)
    final paintPath = Paint()
      ..color = Colors.green
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    // Paint configuration for collision points (red filled circles)
    final paintCollision = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    // Don't attempt to draw a path if there aren't enough points
    if (path.length < 2) return;

    // Start building the path from the first point
    final pathToDraw = Path()..moveTo(path[0].x, path[0].y);

    // Connect all remaining points with lines
    for (int i = 1; i < path.length; i++) {
      pathToDraw.lineTo(path[i].x, path[i].y);
    }

    // Draw the green path on the canvas
    canvas.drawPath(pathToDraw, paintPath);

    // Draw red dots at all positions where a collision occurred
    for (var point in path.where((p) => p.collision)) {
      canvas.drawCircle(Offset(point.x, point.y), 6, paintCollision);
    }
  }

  // Always repaint if something changes (e.g., the path is updated)
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
