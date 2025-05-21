import 'package:flutter/material.dart';
import '../models/log_entry.dart';

// ViewModel that manages a list of log entries for the mower system.
// Extends ChangeNotifier for reactive updates.
class LogViewModel extends ChangeNotifier {
  // Private list of log entries initialized with some sample data
  final List<LogEntry> _logs = [
    LogEntry(
      title: "Mower started",
      type: LogType.event,
      description: "The mower started operation at 08:32.",
      // Timestamp set to 5 minutes ago
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      imageUrl: "https://fastly.picsum.photos/id/17/2500/1667.jpg?hmac=HD-JrnNUZjFiP2UZQvWcKrgLoC_pc_ouUSWv8kHsJJY",
    ),
    LogEntry(
      title: "Obstacle detected",
      type: LogType.error,
      description: "A potential obstacle was detected on the front sensor.",
      // Timestamp set to 12 minutes ago
      timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
      imageUrl: "https://via.placeholder.com/300x200.png?text=Obstacle",
    ),
    LogEntry(
      title: "Charging complete",
      type: LogType.event,
      description: "Mower battery fully charged at station.",
      // Timestamp set to 1 hour ago
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      imageUrl: "https://via.placeholder.com/300x200.png?text=Charged",
    ),
  ];

  // Public getter that returns a sorted copy of the logs,
  // sorted with the newest entries first.
  List<LogEntry> get logs {
    final sorted = List<LogEntry>.from(_logs);
    sorted.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return sorted;
  }
}
