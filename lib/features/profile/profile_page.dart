import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/points_provider.dart';
import '../../../../core/widgets/premium_background.dart';

import 'widgets/profile_header.dart';
import 'widgets/stats_grid.dart';
import 'widgets/activity_heatmap.dart';

import '../../l10n/app_localizations.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: BackButton(color: Theme.of(context).iconTheme.color),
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
              
              // Settings tiles removed as they are available in the side menu
            ],
          ),
        ),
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
