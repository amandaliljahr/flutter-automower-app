import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/mower_path_viewmodel.dart';
import '../widgets/bottom_nav_widget.dart';

// Screen to visualize mower's path and collisions.
class PathScreen extends StatelessWidget {
  const PathScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the view model to access and update path data.
    final viewModel = Provider.of<MowerPathViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mower Path Status'),
        automaticallyImplyLeading: false, // Hide back arrow
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text('Path Visualization'),
          const SizedBox(height: 10),

          // Custom-painted widget showing path and collisions
          Expanded(
            child: CustomPaint(
              painter: MowerPathPainter(
                pathPoints: viewModel.pathPoints,
                collisionPoints: viewModel.collisionPoints,
              ),
              child: Container(),
            ),
          ),

          const SizedBox(height: 20),

          // Buttons for testing/simulating/clearing path data
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            alignment: WrapAlignment.center,
            children: [
              // Adds manual test points
              ElevatedButton(
                onPressed: () {
                  viewModel.addPoint(10, 10);
                  viewModel.addPoint(50, 50);
                  viewModel.addPoint(100, 100, collision: true);
                },
                child: const Text('Add test points'),
              ),

              // Simulates data from an external source
              ElevatedButton(
                onPressed: () {
                  final dummyData = [
                    {"x": 30, "y": 40, "collision": false},
                    {"x": 60, "y": 80, "collision": false},
                    {"x": 90, "y": 120, "collision": true},
                    {"x": 120, "y": 160, "collision": false},
                  ];

                  for (var point in dummyData) {
                    viewModel.addPointFromDynamicData(point);
                  }
                },
                child: const Text('Simulate external data'),
              ),

              // Clears all path points and collisions
              ElevatedButton(
                onPressed: () {
                  viewModel.clearPath();
                },
                child: const Text('Clear'),
              ),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),

      // Bottom navigation with current tab set to index 1
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 1,
        onTap: (index) {
          const routes = ['/home', '/path', '/log'];
          if (index != 1) {
            Navigator.pushReplacementNamed(context, routes[index]);
          }
        },
      ),
    );
  }
}

// CustomPainter that draws the mower path and collisions.
class MowerPathPainter extends CustomPainter {
  final List<Offset> pathPoints;      // Regular path points
  final List<Offset> collisionPoints; // Collision markers

  MowerPathPainter({required this.pathPoints, required this.collisionPoints});

  @override
  void paint(Canvas canvas, Size size) {
    // Paint for regular path lines
    final paint = Paint()
      ..color = Colors.green
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    // Paint for collisions (red circles)
    final collisionPaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    // Draw lines connecting path points
    for (int i = 0; i < pathPoints.length - 1; i++) {
      canvas.drawLine(pathPoints[i], pathPoints[i + 1], paint);
    }

    // Draw collision markers as red dots
    for (final point in collisionPoints) {
      canvas.drawCircle(point, 5.0, collisionPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
