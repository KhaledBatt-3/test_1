import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/premium_background.dart';
import '../../core/widgets/custom_app_bar.dart';
import '../../l10n/app_localizations.dart';

class DistressPage extends StatelessWidget {
  const DistressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              CustomAppBar(title: l10n.distressTitle),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHeader(context, l10n.distressHeader),
                      const SizedBox(height: 24),
                      
                      // TIP Skills Section
                      _buildSectionTitle(context, l10n.tipSkills),
                      const SizedBox(height: 12),
                      _buildSkillCard(
                        context, 
                        title: l10n.tipTemp, 
                        content: l10n.tipTempContent,
                        icon: LucideIcons.snowflake,
                        color: Colors.cyan,
                      ),
                      const SizedBox(height: 12),
                      _buildSkillCard(
                        context, 
                        title: l10n.tipExercise, 
                        content: l10n.tipExerciseContent,
                        icon: LucideIcons.activity,
                        color: Colors.orange,
                      ),
                       const SizedBox(height: 12),
                      _buildSkillCard(
                        context, 
                        title: l10n.tipPacedBreath, 
                        content: l10n.tipPacedBreathContent,
                        icon: LucideIcons.wind,
                        color: Colors.blue,
                      ),

                      const SizedBox(height: 32),
                      
                      // SELF-SOOTHE Section
                      _buildSectionTitle(context, l10n.selfSoothe),
                       const SizedBox(height: 12),
                      _buildSkillCard(
                        context, 
                        title: l10n.selfSootheGrounding, 
                        content: l10n.selfSootheContent,
                        icon: LucideIcons.eye,
                        color: Colors.purple,
                      ),

                      const SizedBox(height: 32),
                      _buildSectionTitle(context, l10n.stopSkill),
                       const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                        ),
                        child: Column(
                          children: [
                            _buildStopRow(context, "S", l10n.stopS, l10n.stopSDesc),
                            const Divider(),
                            _buildStopRow(context, "T", l10n.stopT, l10n.stopTDesc),
                            const Divider(),
                            _buildStopRow(context, "O", l10n.stopO, l10n.stopODesc),
                            const Divider(),
                            _buildStopRow(context, "P", l10n.stopP, l10n.stopPDesc),
                          ],
                        ),
                      ),
                       const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildSectionTitle(BuildContext context, String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildSkillCard(BuildContext context, {required String title, required String content, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStopRow(BuildContext context, String letter, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            letter,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.redAccent),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 2),
                Text(desc, style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
