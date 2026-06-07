import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/log_entry.dart';

class DbService {
  Isar? _isar;

  // In-memory fallback for web
  final List<LogEntry> _memoryEntries = [];
  final StreamController<List<LogEntry>> _memoryStream =
      StreamController<List<LogEntry>>.broadcast();

  bool get _useMemory => kIsWeb || _isar == null;

  Future<void> init() async {
    if (kIsWeb) {
      // On web, use in-memory storage (Isar WASM not bundled)
      return;
    }

    try {
      final dir = await getApplicationDocumentsDirectory();
      _isar = await Isar.open(
        [LogEntrySchema],
        directory: dir.path,
      );
    } catch (e) {
      debugPrint('Isar init failed, using in-memory fallback: $e');
    }
  }

  Future<void> addLogEntry(LogEntry entry) async {
    if (_useMemory) {
      _memoryEntries.insert(0, entry);
      _memoryStream.add(List.unmodifiable(_memoryEntries));
      return;
    }

    await _isar!.writeTxn(() async {
      await _isar!.logEntrys.put(entry);
    });
  }

  Future<List<LogEntry>> getTodayEntries() async {
    if (_useMemory) {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      return _memoryEntries
          .where((e) => e.timestamp.isAfter(startOfDay))
          .toList();
    }

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    return _isar!.logEntrys
        .filter()
        .timestampGreaterThan(startOfDay)
        .sortByTimestampDesc()
        .findAll();
  }

  Stream<List<LogEntry>> watchTodayEntries() {
    if (_useMemory) {
      // Emit current state immediately, then listen for updates
      return Stream.multi((controller) {
        final now = DateTime.now();
        final startOfDay = DateTime(now.year, now.month, now.day);
        // Emit current entries immediately
        controller.add(
          _memoryEntries
              .where((e) => e.timestamp.isAfter(startOfDay))
              .toList(),
        );
        // Then forward all future updates
        final sub = _memoryStream.stream.listen((entries) {
          controller.add(
            entries
                .where((e) => e.timestamp.isAfter(startOfDay))
                .toList(),
          );
        });
        controller.onCancel = () => sub.cancel();
      });
    }

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    return _isar!.logEntrys
        .filter()
        .timestampGreaterThan(startOfDay)
        .sortByTimestampDesc()
        .watch(fireImmediately: true);
  }
}
