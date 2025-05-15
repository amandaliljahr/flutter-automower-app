import 'package:flutter/material.dart';

class AutoModeButtonsWidget extends StatelessWidget {
  final VoidCallback onStartAuto;
  final VoidCallback onStopAuto;

  const AutoModeButtonsWidget({
    super.key,
    required this.onStartAuto,
    required this.onStopAuto,
  });

  @override
  Widget build(BuildContext context) {
    const double spacing = 12.0;

    return Column(
      children: [
        const SizedBox(height: spacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: onStartAuto,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[850],
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                'Start Auto',
                style: TextStyle(
                  color: Colors.greenAccent[400],
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: onStopAuto,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[850],
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                'Stop Auto',
                style: TextStyle(
                  color: Colors.redAccent[400],
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
