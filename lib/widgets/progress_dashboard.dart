import 'package:flutter/material.dart';
import '../models/log_entry.dart';

class ProgressDashboard extends StatelessWidget {
  final List<LogEntry> entries;

  const ProgressDashboard({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    // Calculate dynamic percentages WEIGHTED BY DURATION
    int totalEntries = entries.length;
    double workTotal = 0, healthTotal = 0, leisureTotal = 0, maintenanceTotal = 0;
    int totalMinutes = 0;

    for (var entry in entries) {
      final mins = entry.durationMinutes.toDouble();
      workTotal += entry.workScore * mins;
      healthTotal += entry.healthScore * mins;
      leisureTotal += entry.leisureScore * mins;
      maintenanceTotal += entry.maintenanceScore * mins;
      totalMinutes += entry.durationMinutes;
    }

    double sumScores = workTotal + healthTotal + leisureTotal + maintenanceTotal;
    if (sumScores == 0) sumScores = 1;

    int workFlex = ((workTotal / sumScores) * 100).round();
    int healthFlex = ((healthTotal / sumScores) * 100).round();
    int leisureFlex = ((leisureTotal / sumScores) * 100).round();
    int maintenanceFlex = ((maintenanceTotal / sumScores) * 100).round();

    if (workFlex == 0 && healthFlex == 0 && leisureFlex == 0 && maintenanceFlex == 0) {
      leisureFlex = 100;
    }

    String totalTimeLabel = _formatDuration(totalMinutes);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            'Today',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$totalEntries entries · $totalTimeLabel logged',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 20),

          // Progress Bar
          Container(
            height: 20,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Row(
                children: [
                  if (workFlex > 0)
                    Expanded(flex: workFlex, child: Container(color: Colors.blueAccent)),
                  if (healthFlex > 0)
                    Expanded(flex: healthFlex, child: Container(color: Colors.greenAccent)),
                  if (leisureFlex > 0)
                    Expanded(flex: leisureFlex, child: Container(color: Colors.orangeAccent)),
                  if (maintenanceFlex > 0)
                    Expanded(flex: maintenanceFlex, child: Container(color: Colors.purpleAccent)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _LegendItem(color: Colors.blueAccent, label: 'Work'),
              _LegendItem(color: Colors.greenAccent, label: 'Health'),
              _LegendItem(color: Colors.orangeAccent, label: 'Leisure'),
              _LegendItem(color: Colors.purpleAccent, label: 'Maintenance'),
            ],
          ),

          // Entry List
          if (entries.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Logged Activities',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            ...entries.map((e) => _EntryTile(entry: e)),
          ],
        ],
      ),
    );
  }

  String _formatDuration(int minutes) {
    if (minutes < 60) return '${minutes}m';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return m > 0 ? '${h}h ${m}m' : '${h}h';
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _EntryTile extends StatelessWidget {
  final LogEntry entry;

  const _EntryTile({required this.entry});

  static const _categoryColors = {
    'work': Colors.blueAccent,
    'health': Colors.greenAccent,
    'leisure': Colors.orangeAccent,
    'maintenance': Colors.purpleAccent,
  };

  static const _categoryIcons = {
    'work': Icons.work_outline,
    'health': Icons.favorite_outline,
    'leisure': Icons.sports_esports_outlined,
    'maintenance': Icons.build_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final cat = entry.predictedCategory ?? 'leisure';
    final color = _categoryColors[cat] ?? Colors.orangeAccent;
    final icon = _categoryIcons[cat] ?? Icons.circle_outlined;
    final durationLabel = _formatDuration(entry.durationMinutes);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              entry.rawText,
              style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.9)),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              durationLabel,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(int minutes) {
    if (minutes < 60) return '${minutes}m';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return m > 0 ? '${h}h ${m}m' : '${h}h';
  }
}
