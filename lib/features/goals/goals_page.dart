import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/goals_provider.dart';
import '../../../../core/utils/confetti_helper.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import 'widgets/goal_card.dart';
import 'widgets/add_goal_sheet.dart';
import '../../l10n/app_localizations.dart';

class GoalsPage extends ConsumerWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider);
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomAppBar(),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.yourGoals,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    IconButton(
                      onPressed: () => showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const AddGoalSheet(),
                      ),
                      icon: const Icon(LucideIcons.plusCircle, color: AppColors.primary, size: 28),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.buildHealthierHabits,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: 32),
                
                if (goals.isEmpty)
                   Center(child: Text(l10n.noGoalsYet)),

                ...goals.map((goal) => GestureDetector(
                  onTap: () {
                     HapticFeedback.lightImpact();
                     ref.read(goalsProvider.notifier).incrementProgress(goal.id);
                     
                     // Check if goal was just completed
                     final updatedGoal = ref.read(goalsProvider).firstWhere((g) => g.id == goal.id);
                     if (updatedGoal.currentProgress == updatedGoal.maxProgress) {
                       ConfettiHelper.celebrate(context);
                     }
                     
                     ScaffoldMessenger.of(context).removeCurrentSnackBar();
                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${l10n.markProgress} '${goal.title}'! 🎉")));
                  },
                  child: GoalCard(
                    title: goal.title,
                    titleKey: goal.titleKey,
                    target: goal.target,
                    targetKey: goal.targetKey,
                    progress: goal.progressPercentage,
                    accentColor: goal.color,
                    icon: goal.icon,
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
