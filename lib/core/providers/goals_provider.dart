import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_colors.dart';
import '../services/storage_service.dart';
import 'points_provider.dart';

class Goal {
  final String id;
  final String title;
  final String? titleKey; // Optional localization key
  final String target; // e.g., "3x/week"
  final String? targetKey; // Optional localization key for target
  final int currentProgress;
  final int maxProgress;
  final IconData icon;
  final Color color;

  Goal({
    required this.id,
    required this.title,
    this.titleKey,
    required this.target,
    this.targetKey,
    this.currentProgress = 0,
    required this.maxProgress,
    required this.icon,
    required this.color,
  });

  double get progressPercentage => (currentProgress / maxProgress).clamp(0.0, 1.0);

  Goal copyWith({int? currentProgress}) {
    return Goal(
      id: id,
      title: title,
      titleKey: titleKey,
      target: target,
      targetKey: targetKey,
      currentProgress: currentProgress ?? this.currentProgress,
      maxProgress: maxProgress,
      icon: icon,
      color: color,
    );
  }

  // Registry for FontTreeShaking compatibility
  static const Map<String, IconData> iconRegistry = {
    'smartphone': LucideIcons.smartphone,
    'sunset': LucideIcons.sunset,
    'heart': LucideIcons.heart,
    'zap': LucideIcons.zap,
    'book': LucideIcons.book,
    'smile': LucideIcons.smile,
    'target': LucideIcons.target,
    'default': LucideIcons.circle,
  };

  Map<String, dynamic> toJson() {
    // Find key for this icon
    String iconKey = 'default';
    for (var entry in iconRegistry.entries) {
      if (entry.value.codePoint == icon.codePoint) {
        iconKey = entry.key;
        break;
      }
    }

    return {
      'id': id,
      'title': title,
      'titleKey': titleKey,
      'target': target,
      'targetKey': targetKey,
      'currentProgress': currentProgress,
      'maxProgress': maxProgress,
      'iconKey': iconKey, // Save string key instead of raw data
      'colorValue': color.value,
    };
  }

  factory Goal.fromJson(Map<String, dynamic> json) {
    String iconKey = json['iconKey'] ?? 'default';
    // Fallback for old JSON format if any exists (though safe to ignore for fresh install)
    if (json.containsKey('iconCodePoint')) {
       // Legacy handling or just default. Choosing default to be safe on tree-shaking.
       iconKey = 'default'; 
    }

    return Goal(
      id: json['id'],
      title: json['title'],
      titleKey: json['titleKey'],
      target: json['target'],
      targetKey: json['targetKey'],
      currentProgress: json['currentProgress'],
      maxProgress: json['maxProgress'],
      icon: iconRegistry[iconKey] ?? LucideIcons.circle,
      color: Color(json['colorValue']),
    );
  }
}

class GoalsNotifier extends Notifier<List<Goal>> {
  @override
  List<Goal> build() {
    final loaded = StorageService().loadGoals();
    
    // Migration: If loaded goals are missing keys (legacy data), discard them to load new localized defaults
    final hasLegacyData = loaded.any((g) => g.titleKey == null);
    if (loaded.isNotEmpty && !hasLegacyData) return loaded;

    // Default goals if nothing saved
    return [
      Goal(
        id: "1",
        title: "Run flow instead of doomscrolling",
        titleKey: "goalRunFlow",
        target: "3x / week",
        targetKey: "target3xWeek",
        currentProgress: 1,
        maxProgress: 3,
        icon: LucideIcons.smartphone,
        color: AppColors.primary,
      ),
      Goal(
        id: "2",
        title: "Check-in after work",
        titleKey: "goalCheckIn",
        target: "5x / week",
        targetKey: "target5xWeek",
        currentProgress: 3,
        maxProgress: 5,
        icon: LucideIcons.sunset,
        color: AppColors.secondary,
      ),
       Goal(
        id: "3",
        title: "Be kinder to myself",
        titleKey: "goalBeKinder",
        target: "Daily",
        targetKey: "targetDaily",
        currentProgress: 1,
        maxProgress: 1,
        icon: LucideIcons.heart,
        color: AppColors.success,
      ),
    ];
  }

  void addGoal(Goal goal) {
    state = [...state, goal];
    StorageService().saveGoals(state);
  }

  void incrementProgress(String id) {
    state = [
      for (final goal in state)
        if (goal.id == id && goal.currentProgress < goal.maxProgress)
          _incrementAndReward(goal)
        else
          goal
    ];
    StorageService().saveGoals(state);
  }

  Goal _incrementAndReward(Goal goal) {
    final newProgress = goal.currentProgress + 1;
    final isCompleted = newProgress == goal.maxProgress;
    
    // Award points
    if (isCompleted) {
      ref.read(pointsProvider.notifier).addPoints(50); // Bonus for completion
    } else {
      ref.read(pointsProvider.notifier).addPoints(20); // Standard progress
    }

    return goal.copyWith(currentProgress: newProgress);
  }

  void deleteGoal(String id) {
    state = state.where((g) => g.id != id).toList();
    StorageService().saveGoals(state);
  }
}

final goalsProvider = NotifierProvider<GoalsNotifier, List<Goal>>(() {
  return GoalsNotifier();
});
