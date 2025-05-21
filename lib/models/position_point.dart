// A simple model class representing a point in 2D space with optional collision status.
class PositionPoint {
  // The x-coordinate of the point.
  final double x;

  // The y-coordinate of the point.
  final double y;

  // Indicates whether this point represents a collision (e.g., obstacle detected).
  // Defaults to false if not specified.
  final bool collision;

  // Constructs a [PositionPoint] with required [x] and [y] coordinates,
  // and an optional [collision] flag.
  PositionPoint({required this.x, required this.y, this.collision = false});
}
