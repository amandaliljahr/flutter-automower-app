import 'package:flutter/material.dart';

// ViewModel for managing the mower's path and collision points.
// Uses ChangeNotifier to notify listeners of updates.
class MowerPathViewModel extends ChangeNotifier {
  // Private list holding all path points (coordinates of mower's path)
  List<Offset> _pathPoints = [];

  // Private list holding points where collisions occurred
  List<Offset> _collisionPoints = [];

  // Public getters to expose the private lists to the UI or other components
  List<Offset> get pathPoints => _pathPoints;
  List<Offset> get collisionPoints => _collisionPoints;

  // Adds a point to the path.
  // If [collision] is true, also adds the point to the collision list.
  void addPoint(double x, double y, {bool collision = false}) {
    final point = Offset(x, y);
    _pathPoints.add(point);

    if (collision) {
      _collisionPoints.add(point);
    }

    // Notify listeners so UI or dependent components can update
    notifyListeners();
  }

  // Adds a point from a dynamic data map, typically parsed from JSON or similar.
  // Expects keys 'x', 'y' as numbers and optional 'collision' as bool.
  void addPointFromDynamicData(Map<String, dynamic> data) {
    final double? x = (data['x'] as num?)?.toDouble();
    final double? y = (data['y'] as num?)?.toDouble();
    final bool collision = data['collision'] ?? false;

    if (x != null && y != null) {
      addPoint(x, y, collision: collision);
    }
  }

  // Clears both the path points and collision points lists.
  void clearPath() {
    _pathPoints.clear();
    _collisionPoints.clear();

    // Notify listeners that the data has changed (cleared)
    notifyListeners();
  }
}
