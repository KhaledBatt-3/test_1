import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/theme/app_colors.dart';
import 'core/providers/points_provider.dart';
import 'core/utils/confetti_helper.dart';
import 'features/chat/chat_page.dart';
import 'features/daily/daily_page.dart';
import 'features/goals/goals_page.dart';
import 'features/speak/speak_page.dart';
import 'core/widgets/premium_background.dart';

import 'l10n/app_localizations.dart';

import 'features/profile/widgets/settings_drawer.dart';

class MainScaffold extends ConsumerStatefulWidget {
  const MainScaffold({super.key});

  @override
  ConsumerState<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends ConsumerState<MainScaffold> {
  int _currentIndex = 0; // Default to Home (index 0)

  final List<Widget> _pages = const [
    ChatPage(),   // Now first
    DailyPage(),
    GoalsPage(),
    SpeakPage(),
  ];

  @override
  Widget build(BuildContext context) {
    // Listen for level changes
    ref.listen<UserLevel>(levelProvider, (previous, next) {
      if (previous != null && next.minPoints > previous.minPoints) {
        _showLevelUpDialog(context, next);
      }
    });

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return PremiumBackground(
      child: Scaffold(
        drawer: const SettingsDrawer(),
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: SafeArea(
          child: _pages[_currentIndex],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 34),
          child: Container(
            height: 72,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor, // Use theme card color (Midnight/White)
              borderRadius: BorderRadius.circular(36),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(0, LucideIcons.home, l10n.home), // Was Chat
                _buildNavItem(1, LucideIcons.clipboardList, l10n.daily),
                _buildNavItem(2, LucideIcons.target, l10n.goals),
                _buildNavItem(3, LucideIcons.mic, l10n.speak),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLevelUpDialog(BuildContext context, UserLevel newLevel) {
    ConfettiHelper.celebrate(context);
    
    // Get localized name manually or via a helper map if strictly needed, 
    // but here we just show the icon and a generic message or use the nameKey if we want.
    // Ideally we should use the localized string.
    final l10n = AppLocalizations.of(context)!;
    String levelName = "";
    switch(newLevel.nameKey) {
        case 'lvlSeed': levelName = l10n.lvlSeed; break;
        case 'lvlSprout': levelName = l10n.lvlSprout; break;
        case 'lvlExplorer': levelName = l10n.lvlExplorer; break;
        case 'lvlMindful': levelName = l10n.lvlMindful; break;
        case 'lvlMaster': levelName = l10n.lvlMaster; break;
        case 'lvlLegend': levelName = l10n.lvlLegend; break;
        default: levelName = newLevel.nameKey;
    }

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.5), width: 2),
            boxShadow: [
               BoxShadow(
                 color: AppColors.primary.withValues(alpha: 0.3),
                 blurRadius: 20,
                 spreadRadius: 5,
               )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(newLevel.icon, style: const TextStyle(fontSize: 64)),
              const SizedBox(height: 16),
              Text(
                "Level Up!",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "You are now a $levelName",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Awesome!"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? AppColors.primary : Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.5),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? AppColors.primary : Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.5),
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
