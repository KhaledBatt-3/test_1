import 'package:flutter/material.dart';
import '../../../core/models/discovery_insight.dart';
import '../../../core/providers/insights_provider.dart';
import '../../../core/theme/app_colors.dart';

class EmotionChart extends StatelessWidget {
  final List<DiscoveryInsight> insights;

  const EmotionChart({super.key, required this.insights});

  Map<String, int> _getEmotionFrequency() {
    return getEmotionFrequency(insights);
  }

  @override
  Widget build(BuildContext context) {
    final frequency = _getEmotionFrequency();
    if (frequency.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            'No emotion data yet',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    final sortedEmotions = frequency.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final maxCount = sortedEmotions.first.value;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: sortedEmotions.map((entry) {
          final percentage = (entry.value / maxCount);
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      entry.key,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      '${entry.value}',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: percentage,
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                    minHeight: 12,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
