import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/daily_plan_provider.dart';
import '../../../../l10n/app_localizations.dart';

class PlanCard extends ConsumerWidget {
  const PlanCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(dailyPlanProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(LucideIcons.sun, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.todaysFocus,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
             l10n.oneSmallStep,
             style: TextStyle(
               color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8), 
               fontStyle: FontStyle.italic
             ),
          ),
          const SizedBox(height: 16),
          ...tasks.map((task) => _buildTaskItem(context, ref, task)),
        ],
      ),
    );
  }

  Widget _buildTaskItem(BuildContext context, WidgetRef ref, PlanTask task) {
    return GestureDetector(
      onTap: () => ref.read(dailyPlanProvider.notifier).toggleTask(task.id),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: task.isCompleted ? AppColors.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: task.isCompleted ? AppColors.primary : Theme.of(context).dividerColor.withOpacity(0.5),
                  width: 2,
                ),
              ),
              child: task.isCompleted
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _getTaskTitle(context, task),
                style: TextStyle(
                  fontSize: 16,
                  color: task.isCompleted 
                    ? Theme.of(context).disabledColor 
                    : Theme.of(context).textTheme.bodyLarge?.color,
                  decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  String _getTaskTitle(BuildContext context, PlanTask task) {
    if (task.titleKey != null) {
      final l10n = AppLocalizations.of(context)!;
      switch (task.titleKey) {
        case 'taskDrinkWater': return l10n.taskDrinkWater;
        case 'taskDeepBreath': return l10n.taskDeepBreath;
        case 'taskOutside': return l10n.taskOutside;
        case 'taskStretch': return l10n.taskStretch;
        case 'taskGratitude': return l10n.taskGratitude;
        case 'taskPhoneAway': return l10n.taskPhoneAway;
        case 'taskSong': return l10n.taskSong;
        case 'taskTidy': return l10n.taskTidy;
        case 'taskCompliment': return l10n.taskCompliment;
        case 'taskWindow': return l10n.taskWindow;
      }
    }
    return task.title;
  }
}
