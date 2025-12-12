import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/session_provider.dart';

class ActivityHeatmap extends ConsumerWidget {
  const ActivityHeatmap({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(sessionProvider);
    
    // Process sessions into a map of Date -> Count
    final Map<DateTime, int> sessionCounts = {};
    for (var session in sessions) {
      // Normalize to midnight
      final date = DateTime(session.timestamp.year, session.timestamp.month, session.timestamp.day);
      sessionCounts[date] = (sessionCounts[date] ?? 0) + 1;
    }

    // Generate last 28 days (4 weeks)
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // Start 27 days ago to include today
    final startDate = today.subtract(const Duration(days: 27)); 

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Consistency",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Text(
                "Last 4 Weeks",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7, // 7 days a week
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.0,
            ),
            itemCount: 28, // 4 weeks
            itemBuilder: (context, index) {
              final date = startDate.add(Duration(days: index));
              final count = sessionCounts[date] ?? 0;
              final intensity = _calculateIntensity(count);
              
              // Optional: Highlight today?
              final isToday = date.isAtSameMomentAs(today);

              return Tooltip(
                message: "${_formatDate(date)}: $count sessions",
                child: Container(
                  decoration: BoxDecoration(
                    color: _getColorForIntensity(intensity),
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

  Color _getColorForIntensity(int intensity) {
    const baseColor = AppColors.primary;
    switch (intensity) {
      case 0:
        return AppColors.backgroundMiddle; // Empty
      case 1:
        return baseColor.withOpacity(0.3);
      case 2:
        return baseColor.withOpacity(0.6);
      case 3:
        return baseColor;
      default:
        return AppColors.backgroundMiddle;
    }
  }

  String _formatDate(DateTime date) {
    return "${date.month}/${date.day}";
  }
}
