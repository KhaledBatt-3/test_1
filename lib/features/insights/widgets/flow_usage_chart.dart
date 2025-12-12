import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/models/discovery_insight.dart';
import '../../../core/providers/insights_provider.dart';
import '../../../core/theme/app_colors.dart';

class FlowUsageChart extends StatelessWidget {
  final List<DiscoveryInsight> insights;

  const FlowUsageChart({super.key, required this.insights});

  Map<String, int> _getFlowUsage() {
    return getFlowUsageCount(insights);
  }

  IconData _getFlowIcon(String flowType) {
    switch (flowType) {
      case 'decision':
        return LucideIcons.puzzle;
      case 'looping':
        return LucideIcons.repeat;
      case 'worst_case':
        return LucideIcons.alertTriangle;
      case 'overwhelmed':
        return LucideIcons.waves;
      case 'sos':
        return LucideIcons.alertCircle;
      default:
        return LucideIcons.circle;
    }
  }

  String _formatFlowName(String flowType) {
    return flowType
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final usage = _getFlowUsage();
    if (usage.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            'No flow data yet',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    final sortedFlows = usage.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: sortedFlows.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getFlowIcon(entry.key),
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _formatFlowName(entry.key),
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${entry.value} session${entry.value > 1 ? 's' : ''}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${entry.value}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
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
