import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../services/storage_service.dart';
import '../../l10n/app_localizations.dart';

class PointsNotifier extends Notifier<int> {
  @override
  int build() {
    return StorageService().loadPoints();
  }

  void addPoints(int amount) {
    state = state + amount;
    StorageService().savePoints(state);
  }

  void setPoints(int amount) {
    state = amount;
    StorageService().savePoints(state);
  }
}

final pointsProvider = NotifierProvider<PointsNotifier, int>(() {
  return PointsNotifier();
});

class UserLevel {
  final String nameKey; // key for l10n
  final int minPoints;
  final String icon; // emoji or asset

  const UserLevel({required this.nameKey, required this.minPoints, required this.icon});
}

// Level Definitions
const List<UserLevel> appLevels = [
  UserLevel(nameKey: 'lvlLegend', minPoints: 2000, icon: '👑'),
  UserLevel(nameKey: 'lvlMaster', minPoints: 1000, icon: '🛡️'),
  UserLevel(nameKey: 'lvlMindful', minPoints: 500, icon: '🧘'),
  UserLevel(nameKey: 'lvlExplorer', minPoints: 300, icon: '🧭'),
  UserLevel(nameKey: 'lvlSprout', minPoints: 100, icon: '🌿'),
  UserLevel(nameKey: 'lvlSeed', minPoints: 0, icon: '🌱'),
];

final levelProvider = Provider<UserLevel>((ref) {
  final points = ref.watch(pointsProvider);
  return appLevels.firstWhere(
    (lvl) => points >= lvl.minPoints,
    orElse: () => appLevels.last,
  );
});

// Calculate progress to next level (0.0 to 1.0)
final nextLevelProgressProvider = Provider<double>((ref) {
  final points = ref.watch(pointsProvider);
  final current = ref.watch(levelProvider);
  
  // Find next level
  final currentIndex = appLevels.indexOf(current);
  if (currentIndex == 0) return 1.0; // Max level
  
  final next = appLevels[currentIndex - 1]; // List is descending
  
  final range = next.minPoints - current.minPoints;
  final relativePoints = points - current.minPoints;
  
  return (relativePoints / range).clamp(0.0, 1.0);
});

// Helper for formatting, e.g., 1,234
final pointsFormatterProvider = Provider<String>((ref) {
  final points = ref.watch(pointsProvider);
  return NumberFormat.decimalPattern().format(points);
});
