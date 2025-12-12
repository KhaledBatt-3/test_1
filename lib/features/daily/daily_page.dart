import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import 'widgets/daily_timeline.dart';
import 'widgets/plan_card.dart';
import 'widgets/quick_actions.dart';
import 'session_history_page.dart';
import '../insights/insights_page.dart';
import '../../l10n/app_localizations.dart';

import '../../../../core/widgets/custom_app_bar.dart';

class DailyPage extends StatelessWidget {
  const DailyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100), // Space for floating nav
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomAppBar(),
          
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "${l10n.goodMorning}\nKhaled", // Making the name dynamic would be next step
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.barChart3, color: AppColors.primary),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const InsightsPage()),
                    );
                  },
                  tooltip: l10n.insights,
                ),
                IconButton(
                  icon: const Icon(LucideIcons.history, color: AppColors.primary),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SessionHistoryPage()),
                    );
                  },
                  tooltip: l10n.sessionHistory,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          const PlanCard(),
          const SizedBox(height: 24),
          const QuickActions(),
          const SizedBox(height: 24),
          const DailyTimeline(),
        ],
      ),
    );
  }
}
