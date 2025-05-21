import 'package:flutter/material.dart';

// A small status card that shows whether the mower is connected or not.
//
// Changes color, icon, and text based on the `isConnected` boolean.
class ConnectionStatusWidget extends StatelessWidget {
  final bool isConnected;

  const ConnectionStatusWidget({
    super.key,
    required this.isConnected,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // Set background color depending on connection state
      color: isConnected ? Colors.green.shade100 : Colors.red.shade100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            // Display a green check or red error icon
            Icon(
              isConnected ? Icons.check_circle : Icons.error,
              color: isConnected ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 12),
            // Display connection message with bold, colored text
            Text(
              isConnected ? 'Mower Connected' : 'Mower Disconnected',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isConnected ? Colors.green.shade800 : Colors.red.shade800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
