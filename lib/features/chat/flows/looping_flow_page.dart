import 'package:flutter/material.dart';
import '../services/session_log_service.dart';
import 'flow_wizard_layout.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../core/utils/confetti_helper.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/providers/points_provider.dart';
import '../../../../core/providers/ai_provider.dart';

class LoopingFlowPage extends ConsumerStatefulWidget {
  const LoopingFlowPage({super.key});

  @override
  ConsumerState<LoopingFlowPage> createState() => _LoopingFlowPageState();
}

class _LoopingFlowPageState extends ConsumerState<LoopingFlowPage> {
  int _currentStep = 1;
  final int _totalSteps = 8; // Increased from 6

  // New Standard Steps
  String _headCheck = "";
  String _alternativeExplanations = "";

  // Discovery step fields
  String _bodyLocation = "";
  String _emotionLabel = "";
  String _sentenceCompletion = "";
  String _binaryChoice = "";

  String _eventDesc = "";
  String _painfulMoment = "";
  String _mindStory = "";
  String _evidenceFor = "";
  String _evidenceAgainst = "";
  String _kinderStory = "";
  

  bool _isGenerating = false;
  
  final TextEditingController _bodyController = TextEditingController();
  final TextEditingController _sentenceController = TextEditingController();
  final TextEditingController _eventController = TextEditingController();
  final TextEditingController _painController = TextEditingController();
  final TextEditingController _storyController = TextEditingController();
  final TextEditingController _evForController = TextEditingController();
  final TextEditingController _evAgainstController = TextEditingController();
  final TextEditingController _kinderController = TextEditingController();
  final TextEditingController _actionController = TextEditingController();

  final TextEditingController _headCheckController = TextEditingController();
  final TextEditingController _alternativeController = TextEditingController();

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      if (_currentStep == 7) { // Was 5
          // Preset action for step 8
          _actionController.text = AppLocalizations.of(context)!.loopActionPreset;
      }
      setState(() => _currentStep++);
    } else {
      _finishFlow();
    }
  }

  void _prevStep() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
    }
  }

  void _finishFlow() {
    // Log session

    final entry = SessionEntry(
      timestamp: DateTime.now(),
      type: "looping",
      inputs: {
        "discovery": {
          "bodyLocation": _bodyLocation,
          "emotion": _emotionLabel,
          "sentence": _sentenceCompletion,
          "choice": _binaryChoice,
        },
        "event": _eventDesc,
        "painfulMoment": _painfulMoment,
        "mindStory": _mindStory,
        "evidenceFor": _evidenceFor,
        "evidenceAgainst": _evidenceAgainst,
        "kinderStory": _kinderStory,
      },
      suggestedAction: _actionController.text,
    );
    entry.inputs["headCheck"] = _headCheck;
    entry.inputs["alternativeExplanations"] = _alternativeExplanations;

    ref.read(sessionProvider.notifier).addEntry(entry);
    ref.read(pointsProvider.notifier).addPoints(50);
    
    ConfettiHelper.celebrate(context);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${AppLocalizations.of(context)!.loopFinishSnack} +50 ${AppLocalizations.of(context)!.points}")));

  }

  Future<void> _generateSuggestion() async {
    setState(() => _isGenerating = true);
    final l10n = AppLocalizations.of(context)!;
    
    final suggestion = await ref.read(aiServiceProvider).generateAdvice(
      flowType: "looping",
      data: {
        "emotion": _emotionLabel,
        "story": _mindStory,
        "evidenceFor": _evidenceFor,
        "evidenceAgainst": _evidenceAgainst,
      },
      languageCode: l10n.localeName,
    );
    
    setState(() {
      _isGenerating = false;
      if (suggestion != null) {
        _actionController.text = suggestion;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FlowWizardLayout(
      title: _getTitle(l10n),
      currentStep: _currentStep,
      totalSteps: _totalSteps,
      content: _buildStepContent(l10n),
      onBack: _currentStep > 1 ? _prevStep : null,
      onNext: _nextStep,
      nextLabel: _currentStep == _totalSteps ? l10n.finish : l10n.next,
      isNextEnabled: _isNextEnabled(),
    );
  }

  String _getTitle(AppLocalizations l10n) {
    switch (_currentStep) {
      case 1: return "Pulse Check";
      case 2: return l10n.loopTitle1;
      case 3: return l10n.loopTitle2;
      case 4: return l10n.loopTitle3;
      case 5: return l10n.loopTitle4;
      case 6: return l10n.loopTitle5;
      case 7: return "Perspective Shift";
      default: return l10n.loopTitle6;
    }
  }

  bool _isNextEnabled() {
     return true; // Simplified for UX smooth flow, or add validators
  }

  Widget _buildStepContent(AppLocalizations l10n) {
    switch (_currentStep) {
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "What's going inside your head right now? And about what?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _headCheckController,
              onChanged: (val) => setState(() => _headCheck = val),
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: "I'm thinking about...",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        );
      case 2:
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.loopBodyPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextField(
                controller: _bodyController,
                onChanged: (val) => _bodyLocation = val,
                decoration: InputDecoration(hintText: l10n.loopBodyHint, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              
              Text(l10n.loopEmotionPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: ["Regretful", "Ashamed", "Angry", "Hurt", "Embarrassed"].map((emotion) {
                  String label = emotion;
                  if (emotion == "Regretful") label = l10n.emotionRegretful;
                  if (emotion == "Ashamed") label = l10n.emotionAshamed;
                  if (emotion == "Angry") label = l10n.emotionAngry;
                  if (emotion == "Hurt") label = l10n.emotionHurt;
                  if (emotion == "Embarrassed") label = l10n.emotionEmbarrassed;

                  return ChoiceChip(
                    label: Text(label),
                    selected: _emotionLabel == emotion,
                    onSelected: (selected) => setState(() => _emotionLabel = selected ? emotion : ""),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              
              Text(l10n.loopSentencePrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextField(
                controller: _sentenceController,
                onChanged: (val) => _sentenceCompletion = val,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: l10n.loopSentenceHint,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              
              Text(l10n.loopResponsibilityPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: SizedBox(width: double.infinity, child: Text(l10n.loopChoiceMe, textAlign: TextAlign.center)),
                      selected: _binaryChoice == "ME",
                      onSelected: (selected) => setState(() => _binaryChoice = selected ? "ME" : ""),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ChoiceChip(
                      label: SizedBox(width: double.infinity, child: Text(l10n.loopChoiceThem, textAlign: TextAlign.center)),
                      selected: _binaryChoice == "THEM",
                      onSelected: (selected) => setState(() => _binaryChoice = selected ? "THEM" : ""),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      case 3:
        return TextField(
            controller: _eventController,
            onChanged: (val) => _eventDesc = val,
            maxLines: 4,
            decoration: InputDecoration(hintText: l10n.loopEventHint, border: const OutlineInputBorder()),
        );
      case 4:
        return TextField(
            controller: _painController,
            onChanged: (val) => _painfulMoment = val,
            maxLines: 4,
            decoration: InputDecoration(hintText: l10n.loopPainHint, border: const OutlineInputBorder()),
        );
      case 5:
        return TextField(
            controller: _storyController,
            onChanged: (val) => _mindStory = val,
            maxLines: 4,
            decoration: InputDecoration(hintText: l10n.loopStoryHint, border: const OutlineInputBorder()),
        );
      case 6:
        return Column(
          children: [
            TextField(
              controller: _evForController,
              onChanged: (val) => _evidenceFor = val,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.evidenceFor, border: const OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _evAgainstController,
              onChanged: (val) => _evidenceAgainst = val,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.evidenceAgainst, border: const OutlineInputBorder()),
            ),
          ],
        );
      case 7:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Is there any other explanation for what's happening? Can you alter your thoughts?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _alternativeController,
              onChanged: (val) => setState(() => _alternativeExplanations = val),
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: "Maybe...",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        );
      case 8:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.kindStoryPrompt, style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 16),
            TextField(
                controller: _kinderController,
                onChanged: (val) => _kinderStory = val,
                maxLines: 4,
                decoration: InputDecoration(hintText: l10n.kindStoryHint, border: const OutlineInputBorder()),
            ),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.actionIdea, style: const TextStyle(fontWeight: FontWeight.bold)),
                if (_isGenerating)
                   const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                else
                   TextButton.icon(
                     onPressed: _generateSuggestion,
                     icon: const Icon(LucideIcons.sparkles, size: 16),
                     label: Text(l10n.aiSuggest),
                   )
              ],
            ),
            const SizedBox(height: 8),
            Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(8)),
                child: TextField(controller: _actionController, maxLines: null, decoration: const InputDecoration.collapsed(hintText: "")),
            ),
          ],
        );
      default: return Container();
    }
  }
}
