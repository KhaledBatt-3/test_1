import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'points_provider.dart';

class PlanTask {
  final String id;
  final String title;
  final String? titleKey; // Optional key
  final bool isCompleted;

  PlanTask({required this.id, required this.title, this.titleKey, this.isCompleted = false});

  PlanTask copyWith({bool? isCompleted}) {
    return PlanTask(
      id: id,
      title: title,
      titleKey: titleKey,
      isCompleted: isCompleted ?? this.isCompleted,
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
    state = [
      for (final task in state)
        if (task.id == id)
          _toggleAndReward(task)
        else
          task
    ];
  }

  PlanTask _toggleAndReward(PlanTask task) {
    final isNowCompleted = !task.isCompleted;
    if (isNowCompleted) {
      ref.read(pointsProvider.notifier).addPoints(10);
    }
    return task.copyWith(isCompleted: isNowCompleted);
  }
}

final dailyPlanProvider = NotifierProvider<DailyPlanNotifier, List<PlanTask>>(() {
  return DailyPlanNotifier();
});
