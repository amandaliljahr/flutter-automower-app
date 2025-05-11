import 'package:flutter/material.dart';
import '../models/position_point.dart';

class PathVisualizationWidget extends StatelessWidget {
  final List<PositionPoint> path;

  const PathVisualizationWidget({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(300, 300),
      painter: PathPainter(path),
    );
  }
}

class PathPainter extends CustomPainter {
  final List<PositionPoint> path;

  PathPainter(this.path);

  @override
  void paint(Canvas canvas, Size size) {
    final paintPath = Paint()
      ..color = Colors.green
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final paintCollision = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    if (path.length < 2) return;

    final pathToDraw = Path()..moveTo(path[0].x, path[0].y);
    for (int i = 1; i < path.length; i++) {
      pathToDraw.lineTo(path[i].x, path[i].y);
    }
    canvas.drawPath(pathToDraw, paintPath);

    for (var point in path.where((p) => p.collision)) {
      canvas.drawCircle(Offset(point.x, point.y), 6, paintCollision);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
