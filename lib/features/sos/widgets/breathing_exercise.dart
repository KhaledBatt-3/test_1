import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

enum BreathingPatternType {
  box,      // 4-4-4-4
  relax,    // 4-7-8
  balance,  // 4-4
}

class BreathingExercise extends StatefulWidget {
  const BreathingExercise({super.key});

  @override
  State<BreathingExercise> createState() => _BreathingExerciseState();
}

class _BreathingExerciseState extends State<BreathingExercise> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late AudioPlayer _audioPlayer;
  bool _isSoundPlaying = false;
  final String _soundUrl = "https://actions.google.com/sounds/v1/water/waves_crashing_on_rock_beach.ogg";
  BreathingPatternType _currentPattern = BreathingPatternType.box;
  String _instructionText = "Inhale";
  
  // Pattern timings in milliseconds
  final Map<BreathingPatternType, List<int>> _timings = {
    BreathingPatternType.box: [4000, 4000, 4000, 4000], // In, Hold, Out, Hold
    BreathingPatternType.relax: [4000, 7000, 8000, 0],  // In, Hold, Out, (No hold)
    BreathingPatternType.balance: [4000, 0, 4000, 0],   // In, (No hold), Out, (No hold)
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    _audioPlayer = AudioPlayer();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _startPattern();
    });
  }

  void _startPattern() {
    _controller.stop();
    _controller.reset();
    _runPhase(0);
  }

  void _runPhase(int phaseIndex) {
    if (!mounted) return;

    final timings = _timings[_currentPattern]!;
    final duration = timings[phaseIndex];
    final nextPhase = (phaseIndex + 1) % 4;

    // Set instruction text
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      switch (phaseIndex) {
        case 0: _instructionText = l10n.breathInhale; break;
        case 1: _instructionText = l10n.breathHold; break;
        case 2: _instructionText = l10n.breathExhale; break;
        case 3: _instructionText = l10n.breathHold; break;
      }
    });
    
    // Skip empty phases (duration 0)
    if (duration == 0) {
      _runPhase(nextPhase);
      return;
    }

    // Animate
    if (phaseIndex == 0) {
      _controller.animateTo(1.0, duration: Duration(milliseconds: duration), curve: Curves.easeInOut)
          .then((_) => _runPhase(nextPhase));
    } else if (phaseIndex == 2) {
      _controller.animateTo(0.0, duration: Duration(milliseconds: duration), curve: Curves.easeInOut)
          .then((_) => _runPhase(nextPhase));
    } else {
      // Hold phases - just wait
      Future.delayed(Duration(milliseconds: duration), () {
        if (mounted) _runPhase(nextPhase);
      });
    }
  }

  void _changePattern(BreathingPatternType pattern) {
    setState(() {
      _currentPattern = pattern;
    });
    _startPattern();
  }

  @override
  void dispose() {
    _controller.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _toggleSound() async {
    if (_isSoundPlaying) {
      await _audioPlayer.stop();
      setState(() => _isSoundPlaying = false);
    } else {
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      await _audioPlayer.play(UrlSource(_soundUrl));
      setState(() => _isSoundPlaying = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Pattern Selector
        Container(
          margin: const EdgeInsets.only(bottom: 32),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPatternTab(context, BreathingPatternType.box),
              _buildPatternTab(context, BreathingPatternType.relax),
              _buildPatternTab(context, BreathingPatternType.balance),
            ],
          ),
        ),

        // Visualizer
        SizedBox(
          height: 240,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final scale = 0.8 + (_controller.value * 0.4); // 0.8 to 1.2
              return Stack(
                alignment: Alignment.center,
                children: [
                  // Outer Glow
                  Container(
                    width: 200 * scale,
                    height: 200 * scale,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.primary.withOpacity(0.2),
                          AppColors.primary.withOpacity(0.0),
                        ],
                      ),
                    ),
                  ),
                  // Middle Circle
                  Container(
                    width: 150 * scale,
                    height: 150 * scale,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(0.1),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                  ),
                  // Inner Content
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _instructionText,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 32),
        TextButton.icon(
          onPressed: _toggleSound,
          icon: Icon(
            _isSoundPlaying ? LucideIcons.volume2 : LucideIcons.volumeX,
            color: _isSoundPlaying ? AppColors.primary : AppColors.textSecondary,
          ),
          label: Text(
            _isSoundPlaying 
                ? AppLocalizations.of(context)!.breathWhiteNoiseOn 
                : AppLocalizations.of(context)!.breathWhiteNoiseAdd,
            style: TextStyle(
              color: _isSoundPlaying ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
          style: TextButton.styleFrom(
            backgroundColor: _isSoundPlaying ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildPatternTab(BuildContext context, BreathingPatternType type) {
    final l10n = AppLocalizations.of(context)!;
    String label = "";
    switch (type) {
      case BreathingPatternType.box: label = l10n.breathPatternBox; break;
      case BreathingPatternType.relax: label = l10n.breathPatternRelax; break;
      case BreathingPatternType.balance: label = l10n.breathPatternBalance; break;
    }
    
    final isSelected = _currentPattern == type;
    return GestureDetector(
      onTap: () => _changePattern(type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label.split('(')[0].trim(), // Shorten label if needed, or keep full
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
