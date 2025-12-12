import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/providers/points_provider.dart';
import '../../../../core/widgets/premium_background.dart';

import 'widgets/profile_header.dart';
import 'widgets/stats_grid.dart';
import 'widgets/activity_heatmap.dart';

import '../../l10n/app_localizations.dart';
import '../../../../core/providers/language_provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.watch(languageProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: BackButton(color: Theme.of(context).iconTheme.color),
        actions: [
          IconButton(
            icon: Icon(LucideIcons.settings, color: Theme.of(context).iconTheme.color),
            onPressed: () {},
          ),
        ],
      ),
      body: PremiumBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, kToolbarHeight + 24, 24, 24), // Added top padding
          child: Column(
            children: [
              const ProfileHeader(),
              const SizedBox(height: 16),
              _buildLevelProgress(context, ref),
              const SizedBox(height: 32),
              const StatsGrid(),
              const SizedBox(height: 24),
              const ActivityHeatmap(),
              const SizedBox(height: 24),
              
              // Settings Tiles
              // _buildSettingsTile(context, ref, LucideIcons.bell, l10n.notifications), // Disabled temporarily
              _buildSettingsTile(
                context, 
                ref,
                LucideIcons.globe, 
                l10n.language, 
                trailing: TextButton(
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    ref.read(languageProvider.notifier).toggleLanguage();
                  },
                  child: Text(
                    currentLocale.languageCode == 'ar' ? 'العربية' : 'English',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                )
              ),
              _buildSettingsTile(
                context, 
                ref,
                LucideIcons.moon, 
                l10n.darkMode, 
                trailing: Switch(
                  value: isDark, 
                  onChanged: (val) {
                    HapticFeedback.lightImpact();
                    ref.read(themeProvider.notifier).toggleTheme();
                  },
                  activeColor: AppColors.primary,
                )
              ),
              _buildSettingsTile(context, ref, LucideIcons.helpCircle, l10n.support),
              _buildSettingsTile(context, ref, LucideIcons.logOut, l10n.logOut, isDestructive: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context, WidgetRef ref, IconData icon, String title, {bool isDestructive = false, Widget? trailing}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final tileColor = isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white.withValues(alpha: 0.5);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: tileColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDestructive ? Colors.red.withValues(alpha: 0.1) : AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 20,
            color: isDestructive ? Colors.red : AppColors.primary,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isDestructive ? Colors.red : Theme.of(context).textTheme.bodyLarge?.color,
          ),
        ),
        trailing: trailing ?? Icon(Icons.chevron_right, color: AppColors.textSecondary),
        onTap: () async {
          if (title == l10n.language) {
            // ...
          } else if (title == l10n.darkMode) {
             ref.read(themeProvider.notifier).toggleTheme();
          } else if (title == l10n.support) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Support coming soon!")));
          } else if (title == l10n.logOut) {
            // Implement logout
          }
        },
      ),
    );
  }
  Widget _buildLevelProgress(BuildContext context, WidgetRef ref) {
    final currentLevel = ref.watch(levelProvider);
    final progress = ref.watch(nextLevelProgressProvider);
    final points = ref.watch(pointsProvider);
    
    final l10n = AppLocalizations.of(context)!;
    String levelName = "";
    switch(currentLevel.nameKey) {
        case 'lvlSeed': levelName = l10n.lvlSeed; break;
        case 'lvlSprout': levelName = l10n.lvlSprout; break;
        case 'lvlExplorer': levelName = l10n.lvlExplorer; break;
        case 'lvlMindful': levelName = l10n.lvlMindful; break;
        case 'lvlMaster': levelName = l10n.lvlMaster; break;
        case 'lvlLegend': levelName = l10n.lvlLegend; break;
        default: levelName = currentLevel.nameKey;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
           Row(
             children: [
               Text(currentLevel.icon, style: const TextStyle(fontSize: 32)),
               const SizedBox(width: 16),
               Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Text(levelName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                   Text("${points} pts", style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                 ],
               ),
               const Spacer(),
               // Maybe "Next: Master" if available? Ignoring to keep simple.
             ],
           ),
           const SizedBox(height: 16),
           LinearProgressIndicator(
             value: progress,
             backgroundColor: Theme.of(context).disabledColor.withValues(alpha: 0.2),
             color: AppColors.primary,
             minHeight: 8,
             borderRadius: BorderRadius.circular(4),
           ),
           const SizedBox(height: 8),
           Align(
             alignment: Alignment.centerRight,
             child: Text("${(progress * 100).toInt()}% to next level", style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
           ),
        ],
      ),
    );
  }
}
