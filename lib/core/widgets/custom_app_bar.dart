import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../providers/points_provider.dart';
import '../theme/app_colors.dart';
import '../../features/profile/profile_page.dart';
import '../../l10n/app_localizations.dart';

class CustomAppBar extends ConsumerWidget {
  final String? title;
  
  const CustomAppBar({super.key, this.title});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pointsFormatted = ref.watch(pointsFormatterProvider);
    final currentLevel = ref.watch(levelProvider);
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Burger Menu
          // Back Button or Burger Menu
          if (Navigator.canPop(context))
            IconButton(
              icon: Icon(
                LucideIcons.chevronLeft,
                color: Theme.of(context).textTheme.bodyLarge?.color,
                size: 28,
              ),
              onPressed: () => Navigator.pop(context),
            )
          else
            IconButton(
              icon: Icon(
                LucideIcons.menu,
                color: Theme.of(context).textTheme.bodyLarge?.color,
                size: 28,
              ),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),

          // Points Chip or Title
          if (title != null)
             Text(
                title!,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
             )
          else
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(Theme.of(context).brightness == Brightness.dark ? 0.3 : 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Text(AppLocalizations.of(context)!.points, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Theme.of(context).textTheme.bodyMedium?.color)),
                const SizedBox(width: 8),
                const Icon(LucideIcons.sprout, size: 16, color: AppColors.textSecondary), 
                const SizedBox(width: 4),
                Text(pointsFormatted, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: Theme.of(context).textTheme.bodyMedium?.color)),
                const SizedBox(width: 8),
                Container(width: 1, height: 16, color: Colors.grey.withOpacity(0.3)),
                const SizedBox(width: 8),
                Text(currentLevel.icon, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 4),
                Text(levelName, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primary)),
              ],
            ),
          ),

          // Avatar
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            ),
            child: const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage("https://i.pravatar.cc/300?img=68"),
            ),
          ),
        ],
      ),
    );
  }
}
