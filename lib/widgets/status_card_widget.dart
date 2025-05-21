import 'package:flutter/material.dart';

// A widget that displays the current status of the mower
// in a stylized card with an icon and colored text.
// 
// The status is provided via a [ValueNotifier], so the UI
// will automatically update when the value changes.
class StatusCardWidget extends StatelessWidget {
  // A notifier that holds the current mower status (e.g., "mowing", "stopped", etc.)
  final ValueNotifier<String> statusNotifier;

  const StatusCardWidget({super.key, required this.statusNotifier});

  // Returns a color based on the current status string
  // to visually indicate the state of the mower.
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'mowing':
        return Colors.green;   // Mowing = normal state
      case 'stopped':
        return Colors.orange;  // Stopped = warning or paused
      case 'collision':
        return Colors.red;     // Collision = error
      default:
        return Colors.grey;    // Unknown or default status
    }
  }

  // Returns an icon based on the current status string
  // to give a quick visual cue of the mower's state.
  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'mowing':
        return Icons.grass;                 // Represents cutting grass
      case 'stopped':
        return Icons.pause_circle_filled;  // Represents paused or stopped state
      case 'collision':
        return Icons.warning;              // Represents a problem
      default:
        return Icons.device_unknown;       // Default icon for unknown status
    }
  }

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder rebuilds the widget when the status changes
    return ValueListenableBuilder<String>(
      valueListenable: statusNotifier,
      builder: (context, status, child) {
        final color = _getStatusColor(status);
        final icon = _getStatusIcon(status);

        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Status icon with dynamic color and size
                Icon(
                  icon,
                  color: color,
                  size: 32,
                ),
                const SizedBox(width: 16),
                // Status text with matching color and bold style
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
