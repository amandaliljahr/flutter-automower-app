import 'package:flutter/material.dart';
import '../models/log_entry.dart';

class LogViewModel extends ChangeNotifier {
  final List<LogEntry> _logs = [
    LogEntry(
      title: "Mower started",
      type: LogType.event,
      description: "The mower started operation at 08:32.",
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      imageUrl: "https://fastly.picsum.photos/id/17/2500/1667.jpg?hmac=HD-JrnNUZjFiP2UZQvWcKrgLoC_pc_ouUSWv8kHsJJY",
    ),
    LogEntry(
      title: "Obstacle detected",
      type: LogType.error,
      description: "A potential obstacle was detected on the front sensor.",
      timestamp: DateTime.now().subtract(const Duration(minutes: 12)),
      imageUrl: "https://via.placeholder.com/300x200.png?text=Obstacle",
    ),
    LogEntry(
      title: "Charging complete",
      type: LogType.event,
      description: "Mower battery fully charged at station.",
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      imageUrl: "https://via.placeholder.com/300x200.png?text=Charged",
    ),
  ];

  List<LogEntry> get logs {
    final sorted = List<LogEntry>.from(_logs);
    sorted.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return sorted;
  }
}
