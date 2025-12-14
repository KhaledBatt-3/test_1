import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'flows/flow_wizard_layout.dart';
import '../../core/providers/session_provider.dart';
import '../../core/providers/points_provider.dart';
import '../../core/utils/confetti_helper.dart';
import '../../core/theme/app_colors.dart';

class EmotionalRegulationPage extends ConsumerStatefulWidget {
  const EmotionalRegulationPage({super.key});

  @override
  ConsumerState<EmotionalRegulationPage> createState() => _EmotionalRegulationPageState();
}

class _EmotionalRegulationPageState extends ConsumerState<EmotionalRegulationPage> with TickerProviderStateMixin {
  int _currentStep = 1;
  final int _totalSteps = 7;

  // State Variables
  String _headCheck = "";
  String _selectedEmotion = "";
  double _initialIntensity = 5.0;
  String _selectedStrategy = ""; // "breathing", "grounding", "opposite"
  double _finalIntensity = 5.0;
  String _reflection = "";

  // Controllers
  final TextEditingController _headCheckController = TextEditingController();
  final TextEditingController _reflectionController = TextEditingController();

  // Breathing Animation
  AnimationController? _breatheController;
  String _breathePhase = "Inhale";
  int _breathCyclesCompleted = 0;

  // Grounding Checklist
  List<bool> _groundingChecks = [false, false, false, false, false];
  final _groundingLabels = ["5 things you SEE", "4 things you TOUCH", "3 things you HEAR", "2 things you SMELL", "1 thing you TASTE"];

  @override
  void dispose() {
    _breatheController?.dispose();
    _headCheckController.dispose();
    _reflectionController.dispose();
    super.dispose();
  }

  void _initBreathingAnimation() {
    _breatheController?.dispose();
    _breatheController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16), // 4+4+4+4 = 16s per cycle
    )..addListener(() {
        final progress = _breatheController!.value;
        String phase;
        if (progress < 0.25) {
          phase = "Inhale";
        } else if (progress < 0.5) {
          phase = "Hold";
        } else if (progress < 0.75) {
          phase = "Exhale";
        } else {
          phase = "Hold";
        }
        if (phase != _breathePhase) {
          setState(() => _breathePhase = phase);
        }
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() => _breathCyclesCompleted++);
          if (_breathCyclesCompleted < 3) {
            _breatheController?.forward(from: 0);
          }
        }
      });
    _breatheController?.forward();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      if (_currentStep == 4 && _selectedStrategy == "breathing") {
        _initBreathingAnimation();
      }
      setState(() => _currentStep++);
    } else {
      _finishFlow();
    }
  }

  void _prevStep() {
    if (_currentStep > 1) {
      _breatheController?.stop();
      setState(() => _currentStep--);
    }
  }

  void _finishFlow() {
    final entry = SessionEntry(
      timestamp: DateTime.now(),
      type: "emotional_regulation",
      inputs: {
        "headCheck": _headCheck,
        "emotion": _selectedEmotion,
        "initialIntensity": _initialIntensity,
        "strategy": _selectedStrategy,
        "finalIntensity": _finalIntensity,
        "reflection": _reflection,
      },
      suggestedAction: "",
    );

    ref.read(sessionProvider.notifier).addEntry(entry);
    ref.read(pointsProvider.notifier).addPoints(50);

    ConfettiHelper.celebrate(context);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Emotions regulated! +50 Points ✨")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FlowWizardLayout(
      title: _getTitle(),
      currentStep: _currentStep,
      totalSteps: _totalSteps,
      content: _buildStepContent(),
      onBack: _currentStep > 1 ? _prevStep : null,
      onNext: _nextStep,
      nextLabel: _currentStep == _totalSteps ? "Finish" : "Next",
      isNextEnabled: _isNextEnabled(),
    );
  }

  String _getTitle() {
    switch (_currentStep) {
      case 1: return "Pulse Check";
      case 2: return "Identify Emotion";
      case 3: return "Rate Intensity";
      case 4: return "Choose a Strategy";
      case 5: return _getStrategyTitle();
      case 6: return "Re-Rate";
      default: return "Summary";
    }
  }

  String _getStrategyTitle() {
    switch (_selectedStrategy) {
      case "breathing": return "Box Breathing";
      case "grounding": return "5-4-3-2-1 Grounding";
      case "opposite": return "Opposite Action";
      default: return "Strategy";
    }
  }

  bool _isNextEnabled() {
    switch (_currentStep) {
      case 1: return _headCheck.isNotEmpty;
      case 2: return _selectedEmotion.isNotEmpty;
      case 4: return _selectedStrategy.isNotEmpty;
      case 5:
        if (_selectedStrategy == "grounding") {
          return _groundingChecks.where((c) => c).length >= 3;
        }
        if (_selectedStrategy == "breathing") {
          return _breathCyclesCompleted >= 1;
        }
        return true;
      default: return true;
    }
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 1: return _buildPulseCheckStep();
      case 2: return _buildEmotionStep();
      case 3: return _buildIntensityStep(true);
      case 4: return _buildStrategySelectionStep();
      case 5: return _buildStrategyExecutionStep();
      case 6: return _buildIntensityStep(false);
      case 7: return _buildSummaryStep();
      default: return Container();
    }
  }

  Widget _buildPulseCheckStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "What's going on right now? What triggered this feeling?",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _headCheckController,
          onChanged: (val) => setState(() => _headCheck = val),
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: "I'm feeling this way because...",
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  Widget _buildEmotionStep() {
    final emotions = [
      {"label": "Angry", "icon": LucideIcons.flame, "color": Colors.red},
      {"label": "Anxious", "icon": LucideIcons.alertCircle, "color": Colors.orange},
      {"label": "Sad", "icon": LucideIcons.cloudRain, "color": Colors.blue},
      {"label": "Frustrated", "icon": LucideIcons.frown, "color": Colors.deepOrange},
      {"label": "Overwhelmed", "icon": LucideIcons.waves, "color": Colors.purple},
      {"label": "Shame", "icon": LucideIcons.eyeOff, "color": Colors.brown},
      {"label": "Fear", "icon": LucideIcons.ghost, "color": Colors.grey},
      {"label": "Hurt", "icon": LucideIcons.heartCrack, "color": Colors.pink},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("What emotion is most present right now?", style: TextStyle(fontSize: 16)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: emotions.map((e) {
            final isSelected = _selectedEmotion == e["label"];
            final color = e["color"] as Color;
            return GestureDetector(
              onTap: () => setState(() => _selectedEmotion = e["label"] as String),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? color.withOpacity(0.2) : Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: isSelected ? color : Theme.of(context).dividerColor),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(e["icon"] as IconData, size: 18, color: color),
                    const SizedBox(width: 8),
                    Text(e["label"] as String, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildIntensityStep(bool isInitial) {
    final intensity = isInitial ? _initialIntensity : _finalIntensity;
    return Column(
      children: [
        Text(
          isInitial ? "How intense is this emotion?" : "How do you feel now?",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Text(
          "${intensity.round()}",
          style: TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: _getIntensityColor(intensity)),
        ),
        Slider(
          value: intensity,
          min: 1,
          max: 10,
          divisions: 9,
          activeColor: _getIntensityColor(intensity),
          onChanged: (val) => setState(() {
            if (isInitial) {
              _initialIntensity = val;
            } else {
              _finalIntensity = val;
            }
          }),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [Text("1 = Mild"), Text("10 = Extreme")],
        ),
        if (!isInitial && _finalIntensity < _initialIntensity) ...[
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(LucideIcons.trendingDown, color: Colors.green),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Your intensity went from ${_initialIntensity.round()} to ${_finalIntensity.round()}. You're making progress!",
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Color _getIntensityColor(double val) {
    if (val <= 3) return Colors.green;
    if (val <= 6) return Colors.orange;
    return Colors.red;
  }

  Widget _buildStrategySelectionStep() {
    final strategies = [
      {"id": "breathing", "title": "Box Breathing", "desc": "4-4-4-4 breathing pattern to calm your nervous system.", "icon": LucideIcons.wind},
      {"id": "grounding", "title": "5-4-3-2-1 Grounding", "desc": "Use your senses to anchor yourself to the present.", "icon": LucideIcons.mountain},
      {"id": "opposite", "title": "Opposite Action", "desc": "Act opposite to the urge of the emotion.", "icon": LucideIcons.arrowLeftRight},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Pick a regulation strategy to try:", style: TextStyle(fontSize: 16)),
        const SizedBox(height: 16),
        ...strategies.map((s) {
          final isSelected = _selectedStrategy == s["id"];
          return GestureDetector(
            onTap: () => setState(() => _selectedStrategy = s["id"] as String),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.1) : Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isSelected ? AppColors.primary : Theme.of(context).dividerColor, width: isSelected ? 2 : 1),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary.withOpacity(0.2) : Theme.of(context).dividerColor.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(s["icon"] as IconData, color: isSelected ? AppColors.primary : Theme.of(context).iconTheme.color),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s["title"] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(s["desc"] as String, style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color)),
                      ],
                    ),
                  ),
                  if (isSelected) const Icon(LucideIcons.checkCircle2, color: AppColors.primary),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildStrategyExecutionStep() {
    switch (_selectedStrategy) {
      case "breathing": return _buildBreathingExercise();
      case "grounding": return _buildGroundingExercise();
      case "opposite": return _buildOppositeAction();
      default: return const Text("Select a strategy first.");
    }
  }

  Widget _buildBreathingExercise() {
    final progress = _breatheController?.value ?? 0.0;
    double scale = 1.0;
    if (progress < 0.25) {
      scale = 1.0 + (progress / 0.25) * 0.5;
    } else if (progress < 0.5) {
      scale = 1.5;
    } else if (progress < 0.75) {
      scale = 1.5 - ((progress - 0.5) / 0.25) * 0.5;
    } else {
      scale = 1.0;
    }

    return Column(
      children: [
        const Text("Follow the circle. Breathe in sync.", style: TextStyle(fontSize: 16)),
        const SizedBox(height: 32),
        AnimatedBuilder(
          animation: _breatheController ?? const AlwaysStoppedAnimation(0),
          builder: (context, child) {
            return Transform.scale(
              scale: scale,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [AppColors.primary.withOpacity(0.3), AppColors.primary.withOpacity(0.7)],
                  ),
                ),
                child: Center(
                  child: Text(_breathePhase, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 32),
        Text("Cycles completed: $_breathCyclesCompleted / 3", style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color)),
        const SizedBox(height: 16),
        if (_breathCyclesCompleted >= 1)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: const Text("You can proceed when ready, or complete all 3 cycles.", style: TextStyle(color: Colors.green)),
          ),
      ],
    );
  }

  Widget _buildGroundingExercise() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Check off each sense as you focus on it:", style: TextStyle(fontSize: 16)),
        const SizedBox(height: 16),
        ...List.generate(5, (i) {
          return CheckboxListTile(
            value: _groundingChecks[i],
            onChanged: (val) => setState(() => _groundingChecks[i] = val ?? false),
            title: Text(_groundingLabels[i]),
            activeColor: AppColors.primary,
            controlAffinity: ListTileControlAffinity.leading,
          );
        }),
        const SizedBox(height: 16),
        Text(
          "Checked: ${_groundingChecks.where((c) => c).length} / 5 (need at least 3)",
          style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color),
        ),
      ],
    );
  }

  Widget _buildOppositeAction() {
    final oppositeActions = {
      "Angry": "Speak softly, unclench your fists, relax your face.",
      "Anxious": "Approach the situation calmly, slow down your movements.",
      "Sad": "Get active, reach out to someone, do something enjoyable.",
      "Frustrated": "Take a break, practice patience, lower your voice.",
      "Overwhelmed": "Do one small task, delegate, ask for help.",
      "Shame": "Share with a trusted person, practice self-compassion.",
      "Fear": "Approach the feared situation gradually, remind yourself of safety.",
      "Hurt": "Communicate your feelings calmly, set a boundary with kindness.",
    };

    final action = oppositeActions[_selectedEmotion] ?? "Act calmly and slowly.";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("You selected: $_selectedEmotion", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(LucideIcons.lightbulb, color: AppColors.primary),
                  SizedBox(width: 8),
                  Text("Opposite Action:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              const SizedBox(height: 12),
              Text(action, style: const TextStyle(fontSize: 18)),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text("Try this action for a few moments before proceeding.", style: TextStyle(fontStyle: FontStyle.italic)),
      ],
    );
  }

  Widget _buildSummaryStep() {
    final diff = _initialIntensity - _finalIntensity;
    final improved = diff > 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSummaryRow("Emotion", _selectedEmotion),
        _buildSummaryRow("Strategy Used", _getStrategyTitle()),
        _buildSummaryRow("Before", "${_initialIntensity.round()}/10"),
        _buildSummaryRow("After", "${_finalIntensity.round()}/10"),
        const SizedBox(height: 16),
        if (improved)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                const Icon(LucideIcons.sparkles, color: Colors.green),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Great job! You reduced your intensity by ${diff.round()} points.",
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          )
        else if (diff == 0)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: const Text("Your intensity stayed the same. That's okay—regulation takes practice.", style: TextStyle(color: Colors.orange)),
          )
        else
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: const Text("The intensity increased. Sometimes naming and processing emotions brings them to the surface. Be gentle with yourself.", style: TextStyle(color: Colors.blue)),
          ),
        const SizedBox(height: 24),
        const Text("Any final thoughts or reflections?", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: _reflectionController,
          onChanged: (val) => setState(() => _reflection = val),
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: "Optional...",
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 100, child: Text("$label:", style: TextStyle(fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7)))),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }
}
