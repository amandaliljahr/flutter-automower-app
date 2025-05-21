import 'package:flutter/material.dart';
import '../models/log_entry.dart';

// A visual widget that displays a single log entry in a card format.
//
// The card changes color depending on whether it's an error or not.
// When expanded, it shows the full description and an image (if available).
class LogCard extends StatelessWidget {
  final LogEntry log;

  const LogCard({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Adds spacing around each card
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Card(
        // Set card color based on the log type (green = OK, red = error)
        color: log.type == LogType.error ? Colors.red : Colors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        child: ExpansionTile(
          // Padding inside the tile when collapsed
          tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          title: Text(
            log.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            _formatTimestamp(log.timestamp),
            style: const TextStyle(fontSize: 12),
          ),
          children: [
            // Shown when the tile is expanded
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Shows the detailed description
                  Text(log.description),
                  const SizedBox(height: 10),
                  // Displays the image if available, with fallback if it fails to load
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      log.imageUrl,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      // Fallback UI in case image loading fails
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 200,
                          width: double.infinity,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.broken_image, size: 60, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // Formats the timestamp into a readable string, e.g. "2025-05-21 13:45"
  String _formatTimestamp(DateTime timestamp) {
    return "${timestamp.year}-${timestamp.month.toString().padLeft(2, '0')}-${timestamp.day.toString().padLeft(2, '0')} "
           "${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}";
  }
}
