// A simple model class representing a point in 2D space with optional collision status.
class PositionPoint {
  final double x;
  final double y;
  final bool collision;

  // Constructs a [PositionPoint] with required [x] and [y] coordinates,
  // and an optional [collision] flag.
  PositionPoint({required this.x, required this.y, this.collision = false});
}
