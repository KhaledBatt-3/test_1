import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';

class GoalCard extends StatelessWidget {
  final String title;
  final String? titleKey; // Optional key from Goal model
  final String target;
  final String? targetKey; // Optional key from Goal model
  final double progress; // 0.0 to 1.0
  final Color accentColor;
  final IconData icon;

  const GoalCard({
    super.key,
    required this.title,
    this.titleKey,
    required this.target,
    this.targetKey,
    required this.progress,
    required this.accentColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accentColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _getTitle(context),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _getTarget(context),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
                    ),
              ),
              Text(
                "${(progress * 100).toInt()}%",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: accentColor,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: isDark ? Colors.white10 : AppColors.backgroundMiddle,
              valueColor: AlwaysStoppedAnimation<Color>(accentColor),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  String _getTitle(BuildContext context) {
    if (titleKey != null) {
      final l10n = AppLocalizations.of(context)!;
      switch (titleKey) {
        case 'goalRunFlow': return l10n.goalRunFlow;
        case 'goalCheckIn': return l10n.goalCheckIn;
        case 'goalBeKinder': return l10n.goalBeKinder;
      }
    }
    return title;
  }

  String _getTarget(BuildContext context) {
    if (targetKey != null) {
      final l10n = AppLocalizations.of(context)!;
      switch (targetKey) {
        case 'target3xWeek': return l10n.target3xWeek;
        case 'target5xWeek': return l10n.target5xWeek;
        case 'targetDaily': return l10n.targetDaily;
      }
    }
    return target;
  }
}
