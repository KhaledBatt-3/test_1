import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/models/discovery_insight.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/providers/insights_provider.dart';

class InsightsSummary extends StatelessWidget {
  final List<DiscoveryInsight> insights;
  final List<SessionEntry> sessions;

  const InsightsSummary({
    super.key,
    required this.insights,
    required this.sessions,
  });

  String _getMostCommonEmotion() {
    return getMostCommonEmotion(insights) ?? 'N/A';
  }

  String _getMostUsedFlow() {
    if (insights.isEmpty) return 'N/A';
    final usage = getFlowUsageCount(insights);
    return usage.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary.withOpacity(0.1), AppColors.secondary.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  LucideIcons.activity,
                  sessions.length.toString(),
                  'Total Sessions',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  LucideIcons.heart,
                  _getMostCommonEmotion(),
                  'Top Emotion',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  LucideIcons.target,
                  _getMostUsedFlow(),
                  'Most Used Flow',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  LucideIcons.trendingUp,
                  '${insights.length}',
                  'Insights Logged',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
