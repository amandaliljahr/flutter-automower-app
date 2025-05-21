// Enum representing the type of log entry.
// Can be an [event] or an [error].
enum LogType { event, error }

// Model class representing a single log entry with details.
class LogEntry {
  // The title or short summary of the log entry.
  final String title;

  // A detailed description of the log event or error.
  final String description;

  // The timestamp when the log entry was created.
  final DateTime timestamp;

  // A URL pointing to an image related to the log entry.
  final String imageUrl;

  // The type of log entry, indicating whether it is an event or an error.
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
