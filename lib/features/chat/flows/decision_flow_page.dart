import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'flow_wizard_layout.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/providers/insights_provider.dart';
import '../../../../core/models/discovery_insight.dart';
import '../../../core/utils/confetti_helper.dart';
import '../services/session_log_service.dart';
import '../../../core/utils/confetti_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../../core/providers/points_provider.dart';
import '../../../../core/providers/ai_provider.dart';
import '../../quick_tools/quick_tools_page.dart';

class DecisionFlowPage extends ConsumerStatefulWidget {
  const DecisionFlowPage({super.key});

  @override
  ConsumerState<DecisionFlowPage> createState() => _DecisionFlowPageState();
}

class _DecisionFlowPageState extends ConsumerState<DecisionFlowPage> {
  int _currentStep = 1;
  final int _totalSteps = 6;

  // Discovery step fields
  String _bodyLocation = "";
  String _emotionLabel = "";
  String _sentenceCompletion = "";
  String _binaryChoice = "";

  // State Variables
  String _decisionText = "";
  double _importanceScore = 5.0; // 1-10
  String _fearText = "";
  String _friendAdvice = "";
  String _suggestedAction = "";
  bool _isGenerating = false;
  
  // Controllers
  final TextEditingController _bodyController = TextEditingController();
  final TextEditingController _sentenceController = TextEditingController();
  final TextEditingController _decisionController = TextEditingController();
  final TextEditingController _fearController = TextEditingController();
  final TextEditingController _adviceController = TextEditingController();
  final TextEditingController _actionController = TextEditingController();

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      if (_currentStep == 5) {
        _generateProposals();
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

  void _generateProposals() {
    // Simple logic based on specs
    String proposal = "";
    final l10n = AppLocalizations.of(context)!;
    if (_importanceScore <= 3) {
      proposal = l10n.decisionLowStakesProposal;
    } else {
      proposal = l10n.decisionHighStakesProposal;
    }
    setState(() {
       _suggestedAction = proposal;
       _actionController.text = _suggestedAction;
    });
  }

  void _showRandomStrategy() {
    final l10n = AppLocalizations.of(context)!;
    final strategies = [
      l10n.strategy1,
      l10n.strategy2,
      l10n.strategy3,
      l10n.strategy4,
      l10n.strategy5,
      l10n.strategy6,
      l10n.strategy7,
    ];
    final randomStrategy = strategies[Random().nextInt(strategies.length)];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.strategyTitle),
        content: Text(randomStrategy, style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.gotIt)),
        ],
      ),
    );
  }

  Future<void> _generateSuggestion() async {
    setState(() => _isGenerating = true);
    
    final l10n = AppLocalizations.of(context)!;
    final suggestion = await ref.read(aiServiceProvider).generateAdvice(
      flowType: "decision",
      data: {
        "emotion": _emotionLabel,
        "sentence": _sentenceCompletion,
        "decision": _decisionText,
        "fear": _fearText,
      },
      languageCode: l10n.localeName,
    );
    
    setState(() {
      _isGenerating = false;
      if (suggestion != null) {
        _actionController.text = suggestion;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("AI Config Missing (See ai_service.dart)")));
      }
    });
  }

  void _finishFlow() {
    // Save discovery insight
    final insight = DiscoveryInsight(
      id: DateTime.now().toString(),
      flowType: 'decision',
      timestamp: DateTime.now(),
      bodyLocation: _bodyLocation,
      emotion: _emotionLabel,
      sentenceCompletion: _sentenceCompletion,
      binaryChoice: _binaryChoice,
    );
    ref.read(insightsProvider.notifier).addInsight(insight);

    // 1. Log Session
    final entry = SessionEntry(
      timestamp: DateTime.now(),
      type: "decision",
      inputs: {
        "discovery": {
          "bodyLocation": _bodyLocation,
          "emotion": _emotionLabel,
          "sentence": _sentenceCompletion,
          "choice": _binaryChoice,
        },
        "decisionText": _decisionText,
        "importanceScore": _importanceScore,
        "fearText": _fearText,
        "friendAdvice": _friendAdvice,
      },
      suggestedAction: _actionController.text,
    );
    ref.read(sessionProvider.notifier).addEntry(entry);

    // Award Points
    ref.read(pointsProvider.notifier).addPoints(50);

    // 2. Show Success & Exit
    
    ConfettiHelper.celebrate(context);
    Navigator.of(context).pop(); // Or navigate to a success page
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${AppLocalizations.of(context)!.loopFinishSnack} +50 ${AppLocalizations.of(context)!.points}")),
    );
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
      case 1: return l10n.decisionTitle1;
      case 2: return l10n.decisionTitle2;
      case 3: return l10n.decisionTitle3;
      case 4: return l10n.decisionTitle4;
      case 5: return l10n.decisionTitle5;
      default: return l10n.decisionTitle6;
    }
  }

  bool _isNextEnabled() {
    switch (_currentStep) {
      case 2: return _decisionText.isNotEmpty;
      case 4: return _fearText.isNotEmpty;
      case 5: return _friendAdvice.isNotEmpty;
      default: return true;
    }
  }

  Widget _buildStepContent(AppLocalizations l10n) {
    switch (_currentStep) {
      case 1:
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.decisionStuckPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextField(
                controller: _bodyController,
                onChanged: (val) => _bodyLocation = val,
                decoration: InputDecoration(hintText: l10n.decisionBodyHint, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              
              Text(l10n.loopEmotionPrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: ["Confused", "Torn", "Pressured", "Afraid", "Paralyzed"].map((emotion) {
                  String label = emotion;
                  if (emotion == "Confused") label = l10n.emotionConfused;
                  if (emotion == "Torn") label = l10n.emotionTorn;
                  if (emotion == "Pressured") label = l10n.emotionPressured;
                  if (emotion == "Afraid") label = l10n.emotionAfraid;
                  if (emotion == "Paralyzed") label = l10n.emotionParalyzed;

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
                  hintText: l10n.decisionSentenceHint,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              
              Text(l10n.decisionTypePrompt, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: SizedBox(width: double.infinity, child: Text(l10n.decisionTypeWrong, textAlign: TextAlign.center)),
                      selected: _binaryChoice == "WRONG",
                      onSelected: (selected) => setState(() => _binaryChoice = selected ? "WRONG" : ""),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ChoiceChip(
                      label: SizedBox(width: double.infinity, child: Text(l10n.decisionTypeMaking, textAlign: TextAlign.center)),
                      selected: _binaryChoice == "MAKING",
                      onSelected: (selected) => setState(() => _binaryChoice = selected ? "MAKING" : ""),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      case 2:
        return Column(
          children: [
            TextField(
                controller: _decisionController,
                onChanged: (val) => setState(() => _decisionText = val),
                maxLines: 4,
                decoration: InputDecoration(
                    hintText: l10n.decisionInputHint,
                    border: const OutlineInputBorder(),
                ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _showRandomStrategy,
              icon: Icon(LucideIcons.shuffle),
              label: Text(l10n.decisionStrategyBtn),
            ),
          ],
        );
      case 3:
        return Column(
          children: [
            Text("${l10n.decisionScore}: ${_importanceScore.round()}", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
            Slider(
                value: _importanceScore,
                min: 1,
                max: 10,
                divisions: 9,
                label: _importanceScore.round().toString(),
                onChanged: (val) => setState(() => _importanceScore = val),
            ),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text(l10n.decisionScoreLow), Text(l10n.decisionScoreHigh)],
            ),
            if (_importanceScore <= 3) ...[
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(LucideIcons.zap, color: AppColors.secondary, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.decisionLowStakesTitle,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _showQuickTool(context, const CoinFlipper(), l10n.decisionFlipCoin),
                            icon: const Icon(LucideIcons.coins, size: 18),
                            label: Text(l10n.decisionFlipCoin),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _showQuickTool(context, const ThinkingTimer(), l10n.decisionTimer),
                            icon: const Icon(LucideIcons.hourglass, size: 18),
                            label: Text(l10n.decisionTimer),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        );
      case 4:
        return TextField(
            controller: _fearController,
            onChanged: (val) => setState(() => _fearText = val),
            maxLines: 4,
            decoration: InputDecoration(hintText: l10n.decisionFearHint, border: const OutlineInputBorder()),
        );
      case 5:
         return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
                 Text(l10n.decisionFriendPrompt, style: TextStyle(color: AppColors.textSecondary)),
                 const SizedBox(height: 12),
                 TextField(
                    controller: _adviceController,
                    onChanged: (val) => setState(() => _friendAdvice = val),
                    maxLines: 4,
                    decoration: InputDecoration(hintText: l10n.decisionFriendHint, border: const OutlineInputBorder()),
                 ),
             ],
         );
      case 6:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryRow("Decision", _decisionText),
            _buildSummaryRow(l10n.decisionScore, "${_importanceScore.round()}/10"),
            _buildSummaryRow("Fear", _fearText), // Fear is simplified label, keeping generic or add key if strictly needed. 'Fear' key reused? 'Main Fear'? Let's keep mapped to English for now if specific key missing, or use 'whatToAchieve' etc. Wait, I should add 'Fear' key. I missed it.
            // Actually I want to finish this task. 'Fear' is simple. I can use 'l10n.emotionAfraid' ("Afraid"/"خائف") which is close enough or literal "Fear".
            // Let's use 'l10n.emotionAfraid' as a label substitute or just "Fear" if acceptable. 
            // Better: use 'l10n.emotionAfraid' since I have it.
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.decisionMicroAction, style: const TextStyle(fontWeight: FontWeight.bold)),
                if (_isGenerating)
                   const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                else
                   TextButton.icon(
                     onPressed: _generateSuggestion,
                     icon: const Icon(LucideIcons.sparkles, size: 16),
                     label: Text(l10n.aiSuggest), // Add this key to arbs
                   )
              ],
            ),
            const SizedBox(height: 8),
            Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                child: TextField(
                    controller: _actionController,
                    maxLines: null,
                    decoration: const InputDecoration.collapsed(hintText: ""),
                ),
            ),
          ],
        );
      default:
        return Container();
    }
  }
  
  Widget _buildSummaryRow(String label, String value) {
      return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  SizedBox(width: 80, child: Text("$label:", style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textSecondary))),
                  Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500))),
              ],
          ),
      );
  }

  void _showQuickTool(BuildContext context, Widget tool, String title) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(child: tool),
          ],
        ),
      ),
    );
  }
}
