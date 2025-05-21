import 'package:flutter/material.dart';

// A widget with directional control buttons for a mower:
// Forward, Backward, Left, Right, and Stop.
class CommandButtonWidget extends StatelessWidget {
  final VoidCallback onForward;
  final VoidCallback onBackward;
  final VoidCallback onLeft;
  final VoidCallback onRight;
  final VoidCallback onStop;

  const CommandButtonWidget({
    super.key,
    required this.onForward,
    required this.onBackward,
    required this.onLeft,
    required this.onRight,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // Shrinks column to fit its content
      children: [
        // Forward button row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(Icons.arrow_upward, onForward),
          ],
        ),
        const SizedBox(height: 16),

        // Row with Left, Stop, and Right buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(Icons.arrow_back, onLeft),
            const SizedBox(width: 20),
            _buildButton(Icons.stop, onStop),
            const SizedBox(width: 20),
            _buildButton(Icons.arrow_forward, onRight),
          ],
        ),
        const SizedBox(height: 16),

        // Backward button row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(Icons.arrow_downward, onBackward),
          ],
        ),
      ],
    );
  }

  // Creates an individual button with the given icon and action.
  Widget _buildButton(IconData icon, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Rounded corners
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        backgroundColor: Colors.grey[850], // Dark background
      ),
      onPressed: onPressed,
      child: Icon(
        icon,
        size: 28,
        color: Colors.greenAccent[400], // Bright green icon
      ),
    );
  }
}
