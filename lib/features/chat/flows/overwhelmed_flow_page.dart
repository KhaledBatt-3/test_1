import 'package:flutter/material.dart';
import '../services/session_log_service.dart';
import 'flow_wizard_layout.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/providers/points_provider.dart';
import '../../../core/utils/confetti_helper.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/providers/ai_provider.dart';

class OverwhelmedFlowPage extends ConsumerStatefulWidget {
  const OverwhelmedFlowPage({super.key});

  @override
  ConsumerState<OverwhelmedFlowPage> createState() => _OverwhelmedFlowPageState();
}

class _OverwhelmedFlowPageState extends ConsumerState<OverwhelmedFlowPage> {
  int _currentStep = 1;
  final int _totalSteps = 8; // Increased from 6
  
  // New Standard Steps
  String _headCheck = "";
  String _alternativeExplanations = "";

  // Discovery step fields
  String _bodyLocation = "";
  String _emotionLabel = "";
  String _sentenceCompletion = "";
  String _actionOrWorry = "";

  String _brainDump = "";
  List<String> _items = [];
  Map<String, String> _categories = {}; // item -> "Today" | "Later" | "NoControl"
  String _todayPriority = "";
  String _tinyVersion = "";
  String _finalAction = "";
  bool _isGenerating = false;

  final TextEditingController _bodyController = TextEditingController();
  final TextEditingController _sentenceController = TextEditingController();
  final TextEditingController _dumpController = TextEditingController();
  final TextEditingController _tinyController = TextEditingController();
  final TextEditingController _actionController = TextEditingController();

  final TextEditingController _headCheckController = TextEditingController();
  final TextEditingController _alternativeController = TextEditingController();

  void _nextStep() {
    if (_currentStep == 3) { // Parsing dump on Step 3 (was 2)
       _items = _brainDump.split('\n').where((s) => s.trim().isNotEmpty).toList();
       // Optional: Add validation if empty
    }
    
    if (_currentStep < _totalSteps) {
      if (_currentStep == 7) { // Prepare action on step 7 (was 5)
          _actionController.text = AppLocalizations.of(context)!.overwhelmedTinyAction;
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
    // Log Session
    final entry = SessionEntry(
        timestamp: DateTime.now(),
        type: "overwhelmed",
        inputs: {
          "discovery": {
            "bodyLocation": _bodyLocation,
            "emotion": _emotionLabel,
            "sentence": _sentenceCompletion,
            "type": _actionOrWorry,
          },
          "rawItems": _items,
          "categorized": _categories,
          "priority": _todayPriority,
          "tiny": _tinyVersion,
          "headCheck": _headCheck,
          "alternativeExplanations": _alternativeExplanations,
        },
        suggestedAction: _actionController.text,
    );
    ref.read(sessionProvider.notifier).addEntry(entry);
    ref.read(pointsProvider.notifier).addPoints(50);
    
    ConfettiHelper.celebrate(context);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${AppLocalizations.of(context)!.overwhelmedSnack} +50 ${AppLocalizations.of(context)!.points}")));
  }

  Future<void> _generateSuggestion() async {
    setState(() => _isGenerating = true);
    final l10n = AppLocalizations.of(context)!;
    
    final suggestion = await ref.read(aiServiceProvider).generateAdvice(
      flowType: "overwhelmed",
      data: {
        "emotion": _emotionLabel,
        "tasks": _items.join(", "),
        "priority": _todayPriority,
        "tinyStep": _tinyVersion,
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
    );
  }

  String _getTitle(AppLocalizations l10n) {
    switch (_currentStep) {
      case 1: return "Pulse Check";
      case 2: return l10n.overwhelmedTitle1;
      case 3: return l10n.overwhelmedTitle2;
      case 4: return l10n.overwhelmedTitle3;
      case 5: return l10n.overwhelmedTitle4;
      case 6: return l10n.overwhelmedTitle5;
      case 7: return "Perspective Shift";
      default: return l10n.overwhelmedTitle6;
    }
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
              Text(l10n.overwhelmedBodyPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextField(
                controller: _bodyController,
                onChanged: (val) => _bodyLocation = val,
                decoration: InputDecoration(hintText: l10n.overwhelmedBodyHint, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              
              Text(l10n.loopEmotionPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: ["Anxious", "Stuck", "Pressured", "Scattered", "Frozen"].map((emotion) {
                  String label = emotion;
                   if (emotion == "Anxious") label = l10n.moodAnxious;
                   if (emotion == "Stuck") label = l10n.emotionParalyzed; 
                   if (emotion == "Pressured") label = l10n.emotionPressured;
                   if (emotion == "Scattered") label = l10n.emotionConfused; 
                   if (emotion == "Frozen") label = l10n.emotionParalyzed;

                  return ChoiceChip(
                    label: Text(label),
                    selected: _emotionLabel == emotion,
                    onSelected: (selected) => setState(() => _emotionLabel = selected ? emotion : ""),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              
              Text(l10n.overwhelmedSentenceHint, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextField(
                controller: _sentenceController,
                onChanged: (val) => _sentenceCompletion = val,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: l10n.overwhelmedSentenceHint,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              
              Text(l10n.overwhelmedTypePrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: SizedBox(width: double.infinity, child: Text(l10n.overwhelmedTypeDo, textAlign: TextAlign.center)),
                      selected: _actionOrWorry == "DO",
                      onSelected: (selected) => setState(() => _actionOrWorry = selected ? "DO" : ""),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ChoiceChip(
                      label: SizedBox(width: double.infinity, child: Text(l10n.overwhelmedTypeWorry, textAlign: TextAlign.center)),
                      selected: _actionOrWorry == "WORRIED",
                      onSelected: (selected) => setState(() => _actionOrWorry = selected ? "WORRIED" : ""),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      case 3:
        return TextField(
            controller: _dumpController,
            onChanged: (val) => _brainDump = val,
            maxLines: 8,
            decoration: InputDecoration(hintText: l10n.overwhelmedDumpHint, border: const OutlineInputBorder()),
        );
      case 4:
        return Column(
          children: _items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Expanded(child: Text(item, overflow: TextOverflow.ellipsis)),
                DropdownButton<String>(
                   value: _categories[item] ?? "Today",
                   items: [
                       DropdownMenuItem(value: "Today", child: Text(l10n.overwhelmedSortToday)),
                       DropdownMenuItem(value: "Later", child: Text(l10n.overwhelmedSortLater)),
                       DropdownMenuItem(value: "NoControl", child: Text(l10n.overwhelmedSortControl)),
                   ],
                   onChanged: (val) => setState(() => _categories[item] = val!),
                )
              ],
            ),
          )).toList(),
        );
      case 5:
        final todayItems = _items.where((i) => (_categories[i] ?? "Today") == "Today").toList();
        if (todayItems.isEmpty) return Text(l10n.overwhelmedNoTasks);
        return Column(
            children: todayItems.map((item) => RadioListTile<String>(
                title: Text(item),
                value: item,
                groupValue: _todayPriority,
                onChanged: (val) => setState(() => _todayPriority = val!),
            )).toList(),
        );
      case 6:
        return Column(
            children: [
                Text("Priority: $_todayPriority", style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                TextField(
                    controller: _tinyController, onChanged: (val) => _tinyVersion = val, maxLines: 4,
                    decoration: InputDecoration(hintText: l10n.overwhelmedTinyHint, border: const OutlineInputBorder()),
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
                 _buildReviewItem(l10n.overwhelmedRecapFocus, _todayPriority),
                 _buildReviewItem(l10n.overwhelmedRecapTiny, _tinyVersion),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.overwhelmedAction, style: const TextStyle(fontWeight: FontWeight.bold)),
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
                 TextField(controller: _actionController, maxLines: null),
             ],
         );
      default: return Container();
    }
  }

  Widget _buildReviewItem(String label, String value) {
      return Padding(padding: const EdgeInsets.only(bottom: 8), child: Text("$label: $value"));
  }
}
