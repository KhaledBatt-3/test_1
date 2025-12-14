import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'points_provider.dart';

class PlanTask {
  final String id;
  final String title;
  final String? titleKey; // Optional key
  final bool isCompleted;
  final bool isSkipped;

  PlanTask({
    required this.id, 
    required this.title, 
    this.titleKey, 
    this.isCompleted = false,
    this.isSkipped = false,
  });

  PlanTask copyWith({bool? isCompleted, bool? isSkipped}) {
    return PlanTask(
      id: id,
      title: title,
      titleKey: titleKey,
      isCompleted: isCompleted ?? this.isCompleted,
      isSkipped: isSkipped ?? this.isSkipped,
    );
  }
}

class DailyPlanNotifier extends Notifier<List<PlanTask>> {
  @override
  List<PlanTask> build() {
    return _generateRandomTasks();
  }

  List<PlanTask> _generateRandomTasks() {
    final allTasks = [
      {"title": "Drink a glass of water", "key": "taskDrinkWater"},
      {"title": "Take 3 deep breaths", "key": "taskDeepBreath"},
      {"title": "Step outside for fresh air", "key": "taskOutside"},
      {"title": "Stretch for 2 minutes", "key": "taskStretch"},
      {"title": "Write down one gratitude", "key": "taskGratitude"},
      {"title": "Put phone away for 15 mins", "key": "taskPhoneAway"},
      {"title": "Listen to a favorite song", "key": "taskSong"},
      {"title": "Tidy one small surface", "key": "taskTidy"},
      {"title": "Compliment yourself", "key": "taskCompliment"},
      {"title": "Look out the window", "key": "taskWindow"},
    ];
    
    final random = Random();
    // Shuffle and take 3 items
    final shuffled = List<Map<String, String>>.from(allTasks)..shuffle(random);
    final selected = shuffled.take(3).toList();

    return selected.map((t) => PlanTask(id: t["key"]!, title: t["title"]!, titleKey: t["key"])).toList();
  }

  void toggleTask(String id) {
    // Find index of task
    final index = state.indexWhere((t) => t.id == id);
    if (index == -1) return;

    // Check if previous tasks are done or skipped
    // We only allow interacting with the *first* incomplete/unskipped task (Active Task),
    // OR unchecking a previously completed task (though in a linear flow, unchecking might be weird, let's allow it for now but maybe lock it later).
    bool canInteract = true;
    for (int i = 0; i < index; i++) {
        if (!state[i].isCompleted && !state[i].isSkipped) {
            canInteract = false;
            break;
        }
    }

    if (!canInteract) return; // Locked

    state = [
      for (final task in state)
        if (task.id == id)
          _toggleAndReward(task)
        else
          task
    ];
  }

  void skipTask(String id) {
     state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(isSkipped: true, isCompleted: false)
        else
          task
    ];
  }

  PlanTask _toggleAndReward(PlanTask task) {
    final isNowCompleted = !task.isCompleted;
    if (isNowCompleted) {
      ref.read(pointsProvider.notifier).addPoints(10);
    } else {
        // Optional: Deduct points if unchecked? For now, keep it positive only.
    }
    // If completing, ensure skipped is false
    return task.copyWith(isCompleted: isNowCompleted, isSkipped: false);
  }
}

final dailyPlanProvider = NotifierProvider<DailyPlanNotifier, List<PlanTask>>(() {
  return DailyPlanNotifier();
});
