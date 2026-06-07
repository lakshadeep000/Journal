import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/log_entry.dart';

class AiService {
  Map<String, List<String>> _vocab = {};

  Future<void> init() async {
    // Load our mock heuristic model config
    try {
      final jsonString = await rootBundle.loadString('assets/vocab.json');
      final Map<String, dynamic> jsonData = jsonDecode(jsonString);
      jsonData.forEach((key, value) {
        _vocab[key] = List<String>.from(value);
      });
    } catch (e) {
      print('Failed to load mock AI vocab: $e');
    }
    
    // In a real implementation:
    // final interpreter = await tflite.Interpreter.fromAsset('assets/model.tflite');
  }

  void classifyEntry(LogEntry entry) {
    String text = entry.rawText.toLowerCase();
    
    Map<String, double> scores = {
      'work': 0.0,
      'health': 0.0,
      'leisure': 0.0,
      'maintenance': 0.0,
    };
    
    for (var category in _vocab.keys) {
      for (var word in _vocab[category]!) {
        if (text.contains(word)) {
          scores[category] = scores[category]! + 1.0;
        }
      }
    }
    
    double totalScore = scores.values.fold(0, (a, b) => a + b);
    
    if (totalScore == 0) {
      // Default fallback
      scores['leisure'] = 1.0;
      totalScore = 1.0;
    }
    
    entry.workScore = scores['work']! / totalScore;
    entry.healthScore = scores['health']! / totalScore;
    entry.leisureScore = scores['leisure']! / totalScore;
    entry.maintenanceScore = scores['maintenance']! / totalScore;
    
    // Find highest score
    double maxScore = 0;
    String maxCategory = 'leisure';
    scores.forEach((key, value) {
      if (value > maxScore) {
        maxScore = value;
        maxCategory = key;
      }
    });
    
    entry.predictedCategory = maxCategory;
  }
}
