import 'package:isar/isar.dart';

part 'log_entry.g.dart';

@collection
class LogEntry {
  Id id = Isar.autoIncrement;

  late DateTime timestamp;

  late String rawText;

  // Duration of the activity in minutes
  int durationMinutes = 60; // Default 1 hour if not specified

  // Confidence scores for different categories
  double workScore = 0.0;
  double healthScore = 0.0;
  double leisureScore = 0.0;
  double maintenanceScore = 0.0;

  // The primary predicted category
  String? predictedCategory;
}
