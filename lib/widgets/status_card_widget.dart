import 'package:flutter/material.dart';

class StatusCardWidget extends StatelessWidget {
  final ValueNotifier<String> statusNotifier;

  const StatusCardWidget({super.key, required this.statusNotifier});

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'mowing':
        return Colors.green;
      case 'stopped':
        return Colors.orange;
      case 'collision':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'mowing':
        return Icons.directions_car;
      case 'stopped':
        return Icons.pause_circle_filled;
      case 'collision':
        return Icons.warning;
      default:
        return Icons.device_unknown;
    }
  }

  @override
  Widget build(BuildContext context) {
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
                Icon(
                  icon,
                  color: color,
                  size: 32,
                ),
                const SizedBox(width: 16),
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
