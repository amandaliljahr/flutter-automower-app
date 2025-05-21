import 'package:flutter/material.dart';

// A widget with two buttons to control automatic mower mode:
// - 'Start Auto' (green text)
// - 'Stop Auto' (red text)
class AutoModeButtonsWidget extends StatelessWidget {
  final VoidCallback onStartAuto; // Called when 'Start Auto' is pressed
  final VoidCallback onStopAuto;  // Called when 'Stop Auto' is pressed

  const AutoModeButtonsWidget({
    super.key,
    required this.onStartAuto,
    required this.onStopAuto,
  });

  @override
  Widget build(BuildContext context) {
    const double spacing = 12.0; // Spacing between elements

    return Column(
      children: [
        const SizedBox(height: spacing), // Add spacing above buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Start Auto button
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

            // Stop Auto button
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
