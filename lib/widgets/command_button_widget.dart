import 'package:flutter/material.dart';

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
      mainAxisSize: MainAxisSize.min,
      children: [
        // Forward
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(Icons.arrow_upward, onForward),
          ],
        ),
        const SizedBox(height: 16),

        // Left, stop, right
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

        // Backward
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(Icons.arrow_downward, onBackward),
          ],
        ),
      ],
    );
  }

  Widget _buildButton(IconData icon, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        backgroundColor: Colors.grey[850],
      ),
      onPressed: onPressed,
      child: Icon(
        icon,
        size: 28,
        color: Colors.greenAccent[400],
      ),
    );
  }
}
