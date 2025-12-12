import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/providers/language_provider.dart';
import '../../../../l10n/app_localizations.dart';

class SettingsDrawer extends ConsumerWidget {
  const SettingsDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;
    final currentLocale = ref.watch(languageProvider);

    return Drawer(
      backgroundColor: Colors.white, // Explicitly White as requested
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                l10n.settings, // Assuming 'settings' key exists, or use "Settings"
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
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
                  const Divider(height: 32),
                  _buildSettingsTile(context, ref, LucideIcons.logOut, l10n.logOut, isDestructive: true),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                "Version 1.0.0",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context, WidgetRef ref, IconData icon, String title, {bool isDestructive = false, Widget? trailing}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final tileColor = isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03);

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
             // Handled by trailing button usually, but can toggle here too if no trailing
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
}
