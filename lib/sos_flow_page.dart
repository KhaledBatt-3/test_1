import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'features/chat/flows/flow_wizard_layout.dart';
import 'features/sos/widgets/breathing_exercise.dart';
import 'features/sos/widgets/emergency_contacts_sheet.dart';
import 'core/providers/session_provider.dart';
import 'core/providers/insights_provider.dart';
import 'core/models/discovery_insight.dart';
import 'core/utils/confetti_helper.dart';
import 'core/theme/app_colors.dart';
import 'l10n/app_localizations.dart';
import 'core/providers/points_provider.dart';

class SosFlowPage extends ConsumerStatefulWidget {
  const SosFlowPage({super.key});

  @override
  ConsumerState<SosFlowPage> createState() => _SosFlowPageState();
}

class _SosFlowPageState extends ConsumerState<SosFlowPage> with SingleTickerProviderStateMixin {
  int _step = 0; // 0 = discovery, 1 = breathing, 2 = grounding, 3 = anchor
  bool _canContinueFromBreathing = false;


  // Discovery step fields
  String _bodySensations = "";
  double _intensity = 5.0;
  String _emotionLabel = "";
  String _trigger = "";
  
  final TextEditingController _sensationsController = TextEditingController();
  final TextEditingController _triggerController = TextEditingController();
  final TextEditingController _seeController = TextEditingController();
  final TextEditingController _feelController = TextEditingController();
  final TextEditingController _hearController = TextEditingController();

  SosNextChoice _nextChoice = SosNextChoice.home;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          _canContinueFromBreathing = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _sensationsController.dispose();
    _triggerController.dispose();
    _seeController.dispose();
    _feelController.dispose();
    _hearController.dispose();
    super.dispose();
  }

  void _nextStep() {
    setState(() => _step = (_step + 1).clamp(0, 3));
  }

  void _prevStep() {
    setState(() => _step = (_step - 1).clamp(0, 3));
  }

  void _finish() {
    // Save discovery insight
    final insight = DiscoveryInsight(
      id: DateTime.now().toString(),
      flowType: 'sos',
      timestamp: DateTime.now(),
      bodyLocation: _bodySensations,
      emotion: _emotionLabel,
      sentenceCompletion: _trigger,
      intensity: _intensity,
    );
    ref.read(insightsProvider.notifier).addInsight(insight);
    
    // Log SOS Session
    final entry = SessionEntry(
      timestamp: DateTime.now(),
      type: "sos", // Custom type for SOS
      inputs: {
        "discovery": {
          "bodySensations": _bodySensations,
          "intensity": _intensity,
          "emotion": _emotionLabel,
          "trigger": _trigger,
        },
        "see": _seeController.text,
        "feel": _feelController.text,
        "hear": _hearController.text,
        "nextChoice": _nextChoice.toString(),
      },
      suggestedAction: _nextChoice == SosNextChoice.home 
          ? "Went home to rest" 
          : "Proceeded to process emotions",
    );
    ref.read(sessionProvider.notifier).addEntry(entry);
    ref.read(pointsProvider.notifier).addPoints(50);

    ConfettiHelper.celebrate(context);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    // Action button for Emergency
    final emergencyAction = IconButton(
      icon: Icon(LucideIcons.phone, color: AppColors.error),
      onPressed: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => const EmergencyContactsSheet(),
        );
      },
      tooltip: l10n.emergencyTitle,
    );

    return FlowWizardLayout(
      title: _getTitle(l10n),
      currentStep: _step + 1,
      totalSteps: 4,
      content: _buildStep(context),
      onBack: _step > 0 ? _prevStep : null,
      onNext: _step < 3 ? _nextStep : _finish,
      nextLabel: _step < 3 ? l10n.next : l10n.finish,
      isNextEnabled: _isNextEnabled(),
      actions: [emergencyAction],
    );
  }

  String _getTitle(AppLocalizations l10n) {
     switch (_step) {
       case 0: return l10n.sosDiscoveryTitle;
       case 1: return l10n.sosBreathTitle;
       case 2: return l10n.sosGroundTitle;
       case 3: return l10n.sosAnchorTitle;
       default: return "";
     }
  }

  Widget _buildStep(BuildContext context) {
    switch (_step) {
      case 0:
        return _buildDiscoveryStep(context);
      case 1:
        return _buildBreathingStep(context);
      case 2:
        return _buildGroundingStep(context);
      case 3:
        return _buildAnchorStep(context);
      default:
        return Container();
    }
  }

  bool _isNextEnabled() {
    if (_step == 1) return _canContinueFromBreathing;
    return true;
  }


  Widget _buildDiscoveryStep(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.sosDiscoveryTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        Text(l10n.sosBodyPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        TextField(
          controller: _sensationsController,
          onChanged: (val) => _bodySensations = val,
          decoration: InputDecoration(
            hintText: l10n.sosBodyHint,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        
        Text(l10n.sosIntensityPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Row(
          children: [
            Text("${_intensity.round()}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Expanded(
              child: Slider(
                value: _intensity,
                min: 1,
                max: 10,
                divisions: 9,
                onChanged: (val) => setState(() => _intensity = val),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(l10n.sosIntensityMild), Text(l10n.sosIntensityExtreme)],
        ),
        const SizedBox(height: 20),
        
        Text(l10n.sosEmotionPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: ["Panicked", "Overwhelmed", "Numb", "Spiraling", "Can't breathe"].map((emotion) {
                String label = emotion;
                 if (emotion == "Panicked") label = l10n.sosMoodPanicked;
                 if (emotion == "Overwhelmed") label = l10n.sosMoodOverwhelmed;
                 if (emotion == "Numb") label = l10n.sosMoodNumb;
                 if (emotion == "Spiraling") label = l10n.sosMoodSpiraling;
                 if (emotion == "Can't breathe") label = l10n.sosMoodCantBreathe;

            return ChoiceChip(
              label: Text(label),
              selected: _emotionLabel == emotion,
              onSelected: (selected) => setState(() => _emotionLabel = selected ? emotion : ""),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        
        Text(l10n.sosTriggerPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        TextField(
          controller: _triggerController,
          onChanged: (val) => _trigger = val,
          maxLines: 2,
          decoration: InputDecoration(
            hintText: l10n.sosTriggerHint,
            border: const OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  Widget _buildBreathingStep(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        const SizedBox(height: 16),
        Text(l10n.sosBreathTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          l10n.sosBreathInstruct,
          style: const TextStyle(color: Colors.black54, fontSize: 16),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        const BreathingExercise(),
        const SizedBox(height: 12),
        Text(
          l10n.sosBreathSub,
          style: const TextStyle(color: Colors.black45, fontSize: 14),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildGroundingStep(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.sosGroundTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          l10n.sosGroundInstruct,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
        const SizedBox(height: 16),
        _buildInputCard(l10n.sosGroundSee, l10n.sosGroundSeeHint, _seeController),
        _buildInputCard(l10n.sosGroundFeel, l10n.sosGroundFeelHint, _feelController),
        _buildInputCard(l10n.sosGroundHear, l10n.sosGroundHearHint, _hearController),
      ],
    );
  }


  Widget _buildInputCard(String label, String hint, TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: hint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.5),
              contentPadding: const EdgeInsets.all(12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnchorStep(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.sosAnchorTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        Text(
          l10n.sosAnchorText,
          style: const TextStyle(fontSize: 16, height: 1.5),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            l10n.sosAnchorQuote,
            style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.deepPurple),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 32),
        Text(l10n.sosNextPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 16),
        _choiceButton(
          l10n.sosChoiceHome,
          _nextChoice == SosNextChoice.home,
          () => setState(() => _nextChoice = SosNextChoice.home),
        ),
        const SizedBox(height: 12),
        _choiceButton(
          l10n.sosChoiceProcess,
          _nextChoice == SosNextChoice.flows,
          () => setState(() => _nextChoice = SosNextChoice.flows),
        ),
      ],
    );
  }

  Widget _choiceButton(String text, bool selected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: selected ? Colors.deepPurple : Theme.of(context).cardColor.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? Colors.deepPurple : Colors.black12,
            width: selected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: selected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

enum SosNextChoice { home, flows }
