import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/bouncing_button.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/session_provider.dart';

class StatsGrid extends ConsumerWidget {
  const StatsGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(sessionProvider);
    
    // 1. Calculate Entries
    final entries = sessions.length;

    // 2. Calculate Streak
    int streak = 0;
    if (sessions.isNotEmpty) {
      // Sort sessions by date descending
      final uniqueDates = sessions.map((e) {
        return DateTime(e.timestamp.year, e.timestamp.month, e.timestamp.day);
      }).toSet().toList()..sort((a, b) => b.compareTo(a));

      if (uniqueDates.isNotEmpty) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final yesterday = today.subtract(const Duration(days: 1));

        // Check if the most recent entry is today or yesterday to start the streak
        if (uniqueDates.first.isAtSameMomentAs(today) || uniqueDates.first.isAtSameMomentAs(yesterday)) {
          streak = 1;
          for (int i = 0; i < uniqueDates.length - 1; i++) {
            final current = uniqueDates[i];
            final next = uniqueDates[i + 1];
            if (current.subtract(const Duration(days: 1)).isAtSameMomentAs(next)) {
              streak++;
            } else {
              break;
            }
          }
        }
      }
    }

    // 3. Calculate "Clarity" (Mock logic based on session types/volume for now, 
    // or we could add a specific clarity input in the future. 
    // For now, let's base it on session consistency or volume as a proxy).
    // Let's assume every session gives some "clarity". 
    // Maybe Clarity = (Entries Last 7 Days / 7) * 100? Or just flat 100% if active?
    // Let's use a simple heuristic: 1 session today = 100%? 
    // Or maybe Total Clarity = (Total Entries * 2) capped at 100?
    // User wants "real" data. Let's make it: (Streak * 10) + (Entries * 2) capped at 100%?
    // Or average sentiment if we had it.
    // Let's try: Clarity % = (Entries this week / 7) * 100.
    final now = DateTime.now();
    final oneWeekAgo = now.subtract(const Duration(days: 7));
    final entriesLast7Days = sessions.where((e) => e.timestamp.isAfter(oneWeekAgo)).length;
    // Cap at 100% (e.g. if they logged 7 times in 7 days = 100%)
    final clarityScore = ((entriesLast7Days / 7) * 100).clamp(0, 100).round();


    return Row(
      children: [
        _buildStatCard(
            context, 
            "Streak", 
            "$streak", 
            LucideIcons.flame, 
            Colors.orange,
            () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Your daily streak!"))),
        ),
        const SizedBox(width: 12),
        _buildStatCard(
            context, 
            "Entries", 
            "$entries", 
            LucideIcons.bookOpen, 
            Colors.blue,
            () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Total sessions completed"))),
        ),
        const SizedBox(width: 12),
        _buildStatCard(
            context, 
            "Clarity", 
            "$clarityScore%", 
            LucideIcons.zap, 
            Colors.purple,
            () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Clarity based on consistency ($entriesLast7Days this week)"))),
        ),
      ],
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value, IconData icon, Color color, VoidCallback onTap) {
    return Expanded(
      child: BouncingButton(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 8),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
