import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/daily_plan_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/utils/confetti_helper.dart';

class PlanCard extends ConsumerWidget {
  const PlanCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(dailyPlanProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    // Session Completion Listener
    ref.listen(dailyPlanProvider, (previous, next) {
      if (next.isNotEmpty && next.every((t) => t.isCompleted || t.isSkipped)) {
        // Check if we just transitioned to this state
        if (previous == null || !previous.every((t) => t.isCompleted || t.isSkipped)) {
           ConfettiHelper.celebrate(context);
           _showCompletionDialog(context, ref, next);
        }
      }
    });

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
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
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                       gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryVariant]),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))
                      ]
                    ),
                    child: const Icon(LucideIcons.map, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    l10n.todaysFocus,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                  ),
                ],
              ),
               // Reminder Button
               IconButton(
                icon: Icon(LucideIcons.bell, size: 20, color: Theme.of(context).disabledColor),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Reminder set for tomorrow morning!")),
                  );
                },
                tooltip: "Set Reminder",
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Stepper List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return _buildStepItem(context, ref, tasks, index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem(BuildContext context, WidgetRef ref, List<PlanTask> tasks, int index) {
    final task = tasks[index];
    final isLast = index == tasks.length - 1;
    final l10n = AppLocalizations.of(context)!;
    
    // Determine State
    // A task is ACTIVE if:
    // 1. It is NOT completed AND NOT skipped
    // 2. All previous tasks ARE completed OR skipped
    bool isActive = !task.isCompleted && !task.isSkipped;
    if (isActive) {
      for (int i = 0; i < index; i++) {
        if (!tasks[i].isCompleted && !tasks[i].isSkipped) {
          isActive = false;
          break;
        }
      }
    }
    
    final isLocked = !isActive && !task.isCompleted && !task.isSkipped;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline Column
          Column(
            children: [
              // Node
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.isCompleted 
                      ? AppColors.success 
                      : (task.isSkipped 
                          ? Theme.of(context).disabledColor.withOpacity(0.3)
                          : (isActive ? AppColors.primary : Theme.of(context).disabledColor.withOpacity(0.2))),
                  boxShadow: isActive ? [
                    BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 10, spreadRadius: 2)
                  ] : null,
                ),
                child: Center(
                  child: task.isCompleted 
                      ? const Icon(Icons.check, color: Colors.white, size: 18)
                      : (task.isSkipped 
                          ? Icon(Icons.skip_next, color: Theme.of(context).disabledColor, size: 16)
                          : (isLocked ? Icon(LucideIcons.lock, color: Theme.of(context).disabledColor, size: 14) 
                                      : Text("${index + 1}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
                ),
              ),
              // Connector Line
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: task.isCompleted 
                        ? AppColors.success.withOpacity(0.5) 
                        : Theme.of(context).dividerColor.withOpacity(0.5),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          
          // Content Column
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32.0, top: 4),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                           if (!isLocked && !task.isSkipped) {
                               ref.read(dailyPlanProvider.notifier).toggleTask(task.id);
                           }
                      },
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: isLocked ? 0.5 : 1.0,
                        child: Text(
                          _getTaskTitle(context, task),
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                            decoration: (task.isCompleted || task.isSkipped) ? TextDecoration.lineThrough : null,
                            color: (task.isCompleted || task.isSkipped) ? Theme.of(context).disabledColor : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  // Active Task Actions (Skip)
                  if (isActive)
                    Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: TextButton(
                            onPressed: () => ref.read(dailyPlanProvider.notifier).skipTask(task.id),
                            style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                                "Skip", // Localization needed
                                style: TextStyle(
                                  color: Theme.of(context).disabledColor, 
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                            ),
                        ),
                    ),
                ],
              ),
            ),
          ),
        ],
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

  void _showCompletionDialog(BuildContext context, WidgetRef ref, List<PlanTask> tasks) {
      final completedCount = tasks.where((t) => t.isCompleted).length;
      final points = completedCount * 10;
      
      showDialog(
          context: context,
          builder: (context) => Dialog(
              backgroundColor: Theme.of(context).cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                          const Icon(LucideIcons.trophy, size: 48, color: Colors.amber),
                          const SizedBox(height: 16),
                          Text(
                              "Session Complete!",
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                              "You completed $completedCount out of ${tasks.length} tasks.",
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 24),
                          Container(
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(30),
                              ),
                              child: Text(
                                  "+$points Points",
                                  style: const TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                  ),
                              ),
                          ),
                           const SizedBox(height: 32),
                          SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  ),
                                  child: const Text("Continue"),
                              ),
                          ),
                      ],
                  ),
              ),
          ),
      );
  }
}
