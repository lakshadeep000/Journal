import 'package:flutter/material.dart';
import '../models/log_entry.dart';
import '../services/db_service.dart';
import '../services/ai_service.dart';
import '../services/entry_parser.dart';
import '../widgets/progress_dashboard.dart';
import '../widgets/input_area.dart';

class HomeScreen extends StatefulWidget {
  final DbService dbService;
  final AiService aiService;

  const HomeScreen({super.key, required this.dbService, required this.aiService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final EntryParser _parser = EntryParser();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text('Journal Dashboard'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Dashboard Header
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: StreamBuilder<List<LogEntry>>(
                  stream: widget.dbService.watchTodayEntries(),
                  builder: (context, snapshot) {
                    final entries = snapshot.data ?? [];
                    return ProgressDashboard(entries: entries);
                  },
                ),
              ),
            ),
            
            // Input Area
            Expanded(
              flex: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: InputArea(
                  onLogSubmitted: _handleLogSubmitted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogSubmitted(String text) async {
    if (text.trim().isEmpty) return;
    
    // Parse into multiple entries with time extraction
    final entries = _parser.parse(text);
    
    for (final entry in entries) {
      // Run AI classification on each entry
      widget.aiService.classifyEntry(entry);
      await widget.dbService.addLogEntry(entry);
    }
  }
}
