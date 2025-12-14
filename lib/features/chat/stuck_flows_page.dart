import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import 'package:test_1/core/widgets/premium_background.dart';
import 'widgets/score_display.dart';
import 'widgets/brain_visualizer.dart';
import 'widgets/home_flow_card.dart';
import 'widgets/sos_button.dart';
import 'flows/decision_flow_page.dart';
import 'flows/looping_flow_page.dart';
import 'flows/worst_case_flow_page.dart';
import 'flows/overwhelmed_flow_page.dart';
import '../../sos_flow_page.dart';
import '../../l10n/app_localizations.dart';

class StuckFlowsPage extends StatelessWidget {
  const StuckFlowsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;


    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100), // Space for fab/nav
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CustomAppBar(title: "Stuck on Something"),
              const SizedBox(height: 12),
              const SizedBox(height: 12),
              const SizedBox(
                height: 240, // More space for 3D visual
                child: BrainWaveVisualizer(),
              ),
              const SizedBox(height: 24),

              // Flow Options Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.whatsOnYourMind,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.pickOneOption,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                    const SizedBox(height: 24),
                    
                    HomeFlowCard(
                      icon: LucideIcons.puzzle,
                      title: l10n.flowDecisionTitle,
                      description: l10n.flowDecisionDesc,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DecisionFlowPage()),
                      ),
                    ),
                    HomeFlowCard(
                      icon: LucideIcons.repeat,
                      title: l10n.flowLoopingTitle,
                      description: l10n.flowLoopingDesc,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LoopingFlowPage()),
                      ),
                    ),
                    HomeFlowCard(
                      icon: LucideIcons.alertTriangle,
                      title: l10n.flowWorstCaseTitle,
                      description: l10n.flowWorstCaseDesc,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const WorstCaseFlowPage()),
                      ),
                    ),
                    HomeFlowCard(
                      icon: LucideIcons.waves,
                      title: l10n.flowOverwhelmedTitle,
                      description: l10n.flowOverwhelmedDesc,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const OverwhelmedFlowPage()),
                      ),
                    ),
                    const SizedBox(height: 80), // Extra space for SOS button
                  ],
                ),
              ),
            ],
          ),
        ),
        
        // Fixed SOS Button
        Positioned(
          right: 24,
          bottom: 24,
          child: SOSButton(onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SosFlowPage()),
          )),
        ),
      ],
      ),
    ),
  ),
);
  }
}
