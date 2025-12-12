import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/providers/insights_provider.dart';
import '../../core/providers/session_provider.dart';
import '../../core/theme/app_colors.dart';
import 'widgets/emotion_chart.dart';
import 'widgets/flow_usage_chart.dart';
import 'widgets/insights_summary.dart';
import '../../l10n/app_localizations.dart';
import '../../core/widgets/premium_background.dart';

class InsightsPage extends ConsumerWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final insights = ref.watch(insightsProvider);
    final sessions = ref.watch(sessionProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent, // Transparent for PremiumBackground
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(l10n.yourInsights),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.info),
            tooltip: l10n.aboutInsights,
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(l10n.aboutInsights),
                  content: Text(l10n.aboutInsightsDesc),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(l10n.gotIt),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: PremiumBackground(
        child: insights.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: kToolbarHeight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Icon(LucideIcons.barChart3, size: 64, color: AppColors.textSecondary),
                       const SizedBox(height: 16),
                       Text(
                        l10n.noInsightsYet,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                       const SizedBox(height: 8),
                       Text(
                        l10n.completeFlowsHint,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, kToolbarHeight + 24, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InsightsSummary(insights: insights, sessions: sessions),
                    const SizedBox(height: 32),
                    
                    Text(
                      l10n.emotionPatterns,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    EmotionChart(insights: insights),
                    const SizedBox(height: 32),
                    
                    Text(
                      l10n.flowUsage,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    FlowUsageChart(insights: insights),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
      ),
    );
  }
}
