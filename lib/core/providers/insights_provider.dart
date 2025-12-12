import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/discovery_insight.dart';

// Notifier for managing insights list
class Insights extends Notifier<List<DiscoveryInsight>> {
  @override
  List<DiscoveryInsight> build() {
    return [];
  }

  void addInsight(DiscoveryInsight insight) {
    state = [...state, insight];
  }
}

// Provider for insights
final insightsProvider = NotifierProvider<Insights, List<DiscoveryInsight>>(Insights.new);

// Helper functions for analytics
Map<String, int> getEmotionFrequency(List<DiscoveryInsight> insights) {
  final Map<String, int> frequency = {};
  for (final insight in insights) {
    if (insight.emotion != null && insight.emotion!.isNotEmpty) {
      frequency[insight.emotion!] = (frequency[insight.emotion!] ?? 0) + 1;
    }
  }
  return frequency;
}

Map<String, int> getFlowUsageCount(List<DiscoveryInsight> insights) {
  final Map<String, int> usage = {};
  for (final insight in insights) {
    usage[insight.flowType] = (usage[insight.flowType] ?? 0) + 1;
  }
  return usage;
}

String? getMostCommonEmotion(List<DiscoveryInsight> insights) {
  final frequency = getEmotionFrequency(insights);
  if (frequency.isEmpty) return null;
  
  return frequency.entries
      .reduce((a, b) => a.value > b.value ? a : b)
      .key;
}
