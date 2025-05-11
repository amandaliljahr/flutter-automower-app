import 'package:flutter/material.dart';

class MowerPathViewModel extends ChangeNotifier {
  List<Offset> _pathPoints = [];
  List<Offset> _collisionPoints = [];

  List<Offset> get pathPoints => _pathPoints;
  List<Offset> get collisionPoints => _collisionPoints;

  void addPoint(double x, double y, {bool collision = false}) {
    final point = Offset(x, y);
    _pathPoints.add(point);
    if (collision) {
      _collisionPoints.add(point);
    }
    notifyListeners();
  }

  void addPointFromDynamicData(Map<String, dynamic> data) {
    final double? x = (data['x'] as num?)?.toDouble();
    final double? y = (data['y'] as num?)?.toDouble();
    final bool collision = data['collision'] ?? false;

    if (x != null && y != null) {
      addPoint(x, y, collision: collision);
    }
  }

  void clearPath() {
    _pathPoints.clear();
    _collisionPoints.clear();
    notifyListeners();
  }
}
