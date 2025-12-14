import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../log_moment_page.dart';
import '../calm_reset_page.dart';
import '../../../../l10n/app_localizations.dart';
import '../../speak/speak_page.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: _QuickActionCard(
              icon: LucideIcons.penTool,
              label: l10n.logMoment,
              color: AppColors.primary,
              backgroundColor: const Color(0xFFE0F7FA),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LogMomentPage())),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _QuickActionCard(
              icon: LucideIcons.waves,
              label: l10n.calmReset,
              color: AppColors.secondary,
              backgroundColor: const Color(0xFFF3E5F5),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CalmResetPage())),
            ),
          ),
            const SizedBox(width: 16),
          Expanded(
            child: _QuickActionCard(
              icon: LucideIcons.mic,
              label: l10n.voiceJournal,
              color: const Color(0xFF6B4CA4), // Deep Purple
              backgroundColor: const Color(0xFFEDE7F6),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SpeakPage())),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? backgroundColor.withOpacity(0.1) : backgroundColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Theme.of(context).textTheme.bodyMedium?.color),
            ),
          ],
        ),
      ),
    );
  }
}
