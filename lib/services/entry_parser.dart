import '../models/log_entry.dart';

/// Parses a single text input into multiple LogEntry objects,
/// extracting time durations for each activity segment.
class EntryParser {
  /// Splits raw text into individual activity entries.
  ///
  /// Supports inputs like:
  ///   "2 hours coding, 1 hour running, 30 mins cooking"
  ///   "Spent 45 minutes fixing the sink and 2 hours reading"
  ///   "coding 3h, gym 1.5h"
  List<LogEntry> parse(String rawText) {
    if (rawText.trim().isEmpty) return [];

    // Split on common delimiters: commas, "and", newlines, semicolons
    final segments = rawText
        .split(RegExp(r'[,;\n]|\band\b', caseSensitive: false))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    // If no delimiters found, treat the whole text as one entry
    if (segments.isEmpty) {
      segments.add(rawText.trim());
    }

    final now = DateTime.now();
    final entries = <LogEntry>[];

    for (final segment in segments) {
      final duration = _extractDuration(segment);
      final entry = LogEntry()
        ..timestamp = now
        ..rawText = segment
        ..durationMinutes = duration;
      entries.add(entry);
    }

    return entries;
  }

  /// Extracts duration in minutes from text.
  /// Supports patterns like:
  ///   "2 hours", "1.5 hours", "45 minutes", "30 mins", "3h", "90m"
  int _extractDuration(String text) {
    final lower = text.toLowerCase();

    // Pattern: X hour(s) [and] Y minute(s)/min(s)
    final hoursAndMins = RegExp(
      r'(\d+\.?\d*)\s*(?:hours?|hrs?|h)\s*(?:and\s*)?(\d+\.?\d*)\s*(?:minutes?|mins?|m\b)',
    ).firstMatch(lower);
    if (hoursAndMins != null) {
      final hours = double.parse(hoursAndMins.group(1)!);
      final mins = double.parse(hoursAndMins.group(2)!);
      return (hours * 60 + mins).round();
    }

    // Pattern: X hours / X hr / Xh
    final hourMatch = RegExp(r'(\d+\.?\d*)\s*(?:hours?|hrs?|h\b)').firstMatch(lower);
    if (hourMatch != null) {
      final hours = double.parse(hourMatch.group(1)!);
      return (hours * 60).round();
    }

    // Pattern: X minutes / X mins / Xm
    final minMatch = RegExp(r'(\d+\.?\d*)\s*(?:minutes?|mins?|m\b)').firstMatch(lower);
    if (minMatch != null) {
      final mins = double.parse(minMatch.group(1)!);
      return mins.round();
    }

    // Default: 60 minutes if no time mentioned
    return 60;
  }
}
