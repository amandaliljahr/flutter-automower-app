// Enum representing the type of log entry.
// Can be an [event] or an [error].
enum LogType { event, error }

class LogEntry {
  final String title;
  final String description;
  final DateTime timestamp;
  final String imageUrl;
  final LogType type;

  // Constructs a [LogEntry] with all required fields.
  LogEntry({
    required this.title,
    required this.description,
    required this.timestamp,
    required this.imageUrl,
    required this.type,
  });
}
