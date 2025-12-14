import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/providers/session_provider.dart';

class ActivityHeatmap extends ConsumerWidget {
  const ActivityHeatmap({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(sessionProvider);
    
    // Process sessions into a map of Date -> Count
    final Map<DateTime, int> sessionCounts = {};
    for (var session in sessions) {
      final date = DateTime(session.timestamp.year, session.timestamp.month, session.timestamp.day);
      sessionCounts[date] = (sessionCounts[date] ?? 0) + 1;
    }

    // Align to the start of the week (e.g., Monday or local start)
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    // Find the start of the current week (let's assume Monday start for consistency, or use safe strategy)
    // Using weekday: Mon=1, ... Sun=7.
    // We want the grid to end roughly now, but aligned to rows.
    // Calculate start of the week 3 weeks ago to get a 4-week grid.
    final currentWeekday = today.weekday; // 1 (Mon) to 7 (Sun)
    // To start on a specific day (e.g. Sat, Sun, Mon), we can adjust.
    // Let's stick to standard Monday start for ISO, or Sunday if prefer.
    // User mentioned "Sat, Fri" - maybe they want Saturday start?
    // Let's deduce start day from "Sat" mention?
    // Safest is to just start from "Today - 27 days" and assume dynamic headers?
    // BUT user said "Grip as a calendar". Calendar implies fixed weekday columns.
    // Let's use Monday start.
    final daysSinceMonday = currentWeekday - 1;
    final startOfCurrentWeek = today.subtract(Duration(days: daysSinceMonday));
    final startDate = startOfCurrentWeek.subtract(const Duration(days: 21)); // 3 weeks back

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.heatmapConsistency,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Text(
                AppLocalizations.of(context)!.heatmapLast4Weeks,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                    ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Calendar Headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              // Generate headers based on startDate's weekday sequence
              final date = startDate.add(Duration(days: index));
              // Simple day name format: M, T, W or Mon..
              // User asked for "shorten like Sat, Fri" -> 3 letters?
              // Let's use custom list or DateFormat if available, otherwise manual.
              const weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
              // Adjust index based on startDate weekday if needed, but startDate IS aligned to Mon?
              // If startDate is Mon: index 0 is Mon.
              final dayName = weekDays[(startDate.weekday - 1 + index) % 7];
              
              return Expanded(
                child: Text(
                  dayName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.5),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7, 
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: 1.0,
            ),
            itemCount: 28, // 4 weeks
            itemBuilder: (context, index) {
              final row = index ~/ 7; 
              final col = index % 7;
              
              // Row 0 = Current Week
              // Row 1 = Previous Week
              // etc.
              final weekOffset = row; 
              final date = startOfCurrentWeek.subtract(Duration(days: weekOffset * 7)).add(Duration(days: col));
              
              final count = sessionCounts[date] ?? 0;
              final intensity = _calculateIntensity(count);
              
              final isToday = date.isAtSameMomentAs(today);

              return Tooltip(
                message: "${_formatDate(date)}: $count sessions",
                child: Container(
                  decoration: BoxDecoration(
                    color: _getColorForIntensity(intensity, Theme.of(context).brightness == Brightness.dark),
                    borderRadius: BorderRadius.circular(6),
                    border: isToday ? Border.all(color: AppColors.primary, width: 2) : null,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  int _calculateIntensity(int count) {
    if (count == 0) return 0;
    if (count <= 1) return 1;
    if (count <= 3) return 2;
    return 3; 
  }

  Color _getColorForIntensity(int intensity, bool isDark) {
    const baseColor = AppColors.primary;
    final emptyColor = isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.backgroundMiddle;

    switch (intensity) {
      case 0:
        return emptyColor; // Empty
      case 1:
        return baseColor.withValues(alpha: 0.3);
      case 2:
        return baseColor.withValues(alpha: 0.6);
      case 3:
        return baseColor;
      default:
        return emptyColor;
    }
  }

  String _formatDate(DateTime date) {
    return "${date.month}/${date.day}";
  }
}
