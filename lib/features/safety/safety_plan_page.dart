import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/premium_background.dart';
import '../../core/widgets/custom_app_bar.dart';
import '../../l10n/app_localizations.dart';

class SafetyPlanPage extends StatelessWidget {
  const SafetyPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              CustomAppBar(title: l10n.safetyTitle),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildSafetyCard(
                        context,
                        title: l10n.safetyWarningSigns,
                        content: l10n.safetyWarningContent,
                        icon: LucideIcons.alertTriangle,
                        color: Colors.orange,
                        suggestions: [
                            l10n.safetySuggRacing,
                            l10n.safetySuggAngry,
                            l10n.safetySuggIsolate,
                            l10n.safetySuggSleep,
                            l10n.safetySuggHopeless
                        ]
                      ),
                      const SizedBox(height: 16),
                      _buildSafetyCard(
                        context,
                        title: l10n.safetyCopingStrategies,
                        content: l10n.safetyCopingContent,
                        icon: LucideIcons.brain,
                        color: Colors.blue,
                         suggestions: [
                            l10n.safetySuggBreathing,
                            l10n.safetySuggWater,
                            l10n.safetySuggMusic,
                            l10n.safetySuggWalk,
                            l10n.safetySuggGame
                        ]
                      ),
                      const SizedBox(height: 16),
                      _buildSafetyCard(
                        context,
                        title: l10n.safetySocialSettings,
                        content: l10n.safetySocialContent,
                        icon: LucideIcons.users,
                        color: Colors.purple,
                         suggestions: [
                            l10n.safetySuggCoffee,
                            l10n.safetySuggLibrary,
                            l10n.safetySuggFamily,
                            l10n.safetySuggPublic
                        ]
                      ),
                      const SizedBox(height: 16),
                      _buildSafetyCard(
                        context,
                        title: l10n.safetyPeopleHelp,
                        content: l10n.safetyPeopleContent,
                        icon: LucideIcons.phone,
                        color: Colors.green,
                         suggestions: [
                            l10n.safetySuggPartner,
                            l10n.safetySuggFriend,
                            l10n.safetySuggParent,
                            l10n.safetySuggColleague,
                            l10n.safetySuggGroup
                        ]
                      ),
                      const SizedBox(height: 16),
                      _buildSafetyCard(
                        context,
                        title: l10n.safetyProfessionals,
                        content: l10n.safetyProfessionalsContent,
                        icon: LucideIcons.stethoscope,
                        color: Colors.red,
                         suggestions: [
                            l10n.safetySuggTherapist,
                            l10n.safetySuggER,
                            l10n.safetySuggHotline,
                            l10n.safetySuggEMS
                        ]
                      ),
                      const SizedBox(height: 16),
                      _buildSafetyCard(
                        context,
                        title: l10n.safetyEnvironment,
                        content: l10n.safetyEnvironmentContent,
                        icon: LucideIcons.shieldCheck,
                        color: Colors.teal,
                         suggestions: [
                            l10n.safetySuggSharp,
                            l10n.safetySuggMeds,
                            l10n.safetySuggKeys,
                            l10n.safetySuggDrugs
                        ]
                      ),
                      const SizedBox(height: 24),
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

  Widget _buildSafetyCard(BuildContext context, {required String title, required String content, required IconData icon, required Color color, required List<String> suggestions}) {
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
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              fontStyle: FontStyle.italic
            ),
          ),
          const SizedBox(height: 16),
          ...suggestions.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Icon(Icons.circle, size: 6, color: color),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Text(s, style: const TextStyle(fontSize: 15))
                      )
                  ],
              ),
          )),
        ],
      ),
    );
  }
}
