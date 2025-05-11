import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/mower_path_viewmodel.dart';
import '../widgets/bottom_nav_widget.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<MowerPathViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mower Path Status'),
        automaticallyImplyLeading: false, // Förhindrar back-knappen i appbaren
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text('Path Visualization'),
          const SizedBox(height: 10),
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
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  viewModel.addPoint(10, 10);
                  viewModel.addPoint(50, 50);
                  viewModel.addPoint(100, 100, collision: true);
                },
                child: const Text('Add test points'),
              ),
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
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 1, // Sätt rätt index här beroende på var du vill vara
        onTap: (index) {
          const routes = ['/home', '/status', '/settings'];
          if (index != 1) {
            Navigator.pushReplacementNamed(context, routes[index]);
          }
        },
      ),
    );
  }
}

class MowerPathPainter extends CustomPainter {
  final List<Offset> pathPoints;
  final List<Offset> collisionPoints;

  MowerPathPainter({required this.pathPoints, required this.collisionPoints});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    final collisionPaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    for (int i = 0; i < pathPoints.length - 1; i++) {
      canvas.drawLine(pathPoints[i], pathPoints[i + 1], paint);
    }

    for (final point in collisionPoints) {
      canvas.drawCircle(point, 5.0, collisionPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
