import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'session_provider.dart';

class InsightsData {
  final Map<String, int> emotionCounts;
  final Map<String, int> flowCounts;
  final int totalSessions;
  final String? mostCommonEmotion;

  InsightsData({
    required this.emotionCounts,
    required this.flowCounts,
    required this.totalSessions,
    this.mostCommonEmotion,
  });

  bool get isEmpty => totalSessions == 0;
}

final insightsProvider = Provider<InsightsData>((ref) {
  final sessions = ref.watch(sessionProvider);
  
  final Map<String, int> emotionCounts = {};
  final Map<String, int> flowCounts = {};
  
  for (final session in sessions) {
    // Count Flows
    final flowType = session.type;
    flowCounts[flowType] = (flowCounts[flowType] ?? 0) + 1;
    
    // Count Emotions (from quick_log or check-ins)
    if (session.inputs.containsKey('mood')) {
      final mood = session.inputs['mood'] as String;
      emotionCounts[mood] = (emotionCounts[mood] ?? 0) + 1;
    }
  }
  
  String? mostCommon;
  if (emotionCounts.isNotEmpty) {
    mostCommon = emotionCounts.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  }
  
  return InsightsData(
    emotionCounts: emotionCounts,
    flowCounts: flowCounts,
    totalSessions: sessions.length,
    mostCommonEmotion: mostCommon,
  );
});
