
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/points_provider.dart';

import '../../../../core/widgets/premium_background.dart';
import '../../../../l10n/app_localizations.dart';

class BubblePopGame extends ConsumerStatefulWidget {
  const BubblePopGame({super.key});

  @override
  ConsumerState<BubblePopGame> createState() => _BubblePopGameState();
}

class _BubblePopGameState extends ConsumerState<BubblePopGame> {
  // Grid size
  final int rows = 8;
  final int cols = 5;
  late List<bool> poppedState;
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _pointsAwarded = false;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _resetGame() {
    setState(() {
      poppedState = List.filled(rows * cols, false);
      _pointsAwarded = false;
    });
  }

  Future<void> _popBubble(int index) async {
    if (!poppedState[index]) {
      HapticFeedback.lightImpact();
      // Play sound
      try {
        await _audioPlayer.stop(); // Stop previous if any for rapid popping
        await _audioPlayer.play(AssetSource('audio/pop.mp3'), volume: 0.5);
      } catch (e) {
        // Ignore if file missing
        debugPrint("Audio error: $e");
      }
      
      setState(() {
        poppedState[index] = true;
      });
      
      // Auto-reset if all popped?
      if (poppedState.every((p) => p)) {
        if (!_pointsAwarded) {
          _pointsAwarded = true;
          ref.read(pointsProvider.notifier).addPoints(10);
          if (mounted) {
              final l10n = AppLocalizations.of(context)!;
              ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                content: Text("${l10n.gamePoppedAll} ${l10n.gamePointsEarned(10)}"),
                backgroundColor: AppColors.primary,
                duration: const Duration(seconds: 2),
              ),
            );
          }
        }
        Future.delayed(const Duration(seconds: 1), _resetGame);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(l10n.gameBubblePop),
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(LucideIcons.rotateCcw),
              onPressed: _resetGame,
            ),
          ],
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final bubbleSize = constraints.maxWidth / cols;
                
                return Wrap(
                  runSpacing: 8,
                  spacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(rows * cols, (index) {
                    return GestureDetector(
                      onTap: () => _popBubble(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: bubbleSize - 10, // margins
                        height: bubbleSize - 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: poppedState[index] 
                                ? [Colors.grey.withValues(alpha: 0.3), Colors.grey.withValues(alpha: 0.1)]
                                : [
                                    Colors.primaries[index % Colors.primaries.length],
                                    Colors.primaries[index % Colors.primaries.length].withValues(alpha: 0.7)
                                  ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: poppedState[index] ? null : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 4,
                              offset: const Offset(2, 2),
                            )
                          ],
                        ),
                        child: poppedState[index] 
                          ? const Center(child: Icon(Icons.check, size: 16, color: Colors.white54))
                          : null,
                      ),
                    );
                  }),
                );
              }
            ),
          ),
        ),
      ),
    );
  }
}
