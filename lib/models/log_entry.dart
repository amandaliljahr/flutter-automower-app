enum LogType { event, error }

class LogEntry {
  final String title;
  final String description;
  final DateTime timestamp;
  final String imageUrl;
  final LogType type;

  LogEntry({
    required this.title,
    required this.description,
    required this.timestamp,
    required this.imageUrl,
    required this.type,
  });
}
