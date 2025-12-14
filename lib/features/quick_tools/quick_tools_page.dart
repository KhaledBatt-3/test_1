import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';

class QuickToolsPage extends StatefulWidget {
  const QuickToolsPage({super.key});

  @override
  State<QuickToolsPage> createState() => _QuickToolsPageState();
}

class _QuickToolsPageState extends State<QuickToolsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.quickToolsTitle),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: Colors.grey,
          tabs: [
            Tab(icon: const Icon(LucideIcons.coins), text: l10n.tabCoinFlip),
            Tab(icon: const Icon(LucideIcons.hourglass), text: l10n.tabTimer),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          CoinFlipper(),
          ThinkingTimer(),
        ],
      ),
    );
  }
}

class CoinFlipper extends StatefulWidget {
  const CoinFlipper({super.key});

  @override
  State<CoinFlipper> createState() => _CoinFlipperState();
}

class _CoinFlipperState extends State<CoinFlipper> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHeads = true;
  bool _isFlipping = false;
  String? _result;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _controller.addListener(() {
      if (_controller.value >= 0.5 && _isFlipping) {
        setState(() {
          _isHeads = Random().nextBool();
          _isFlipping = false; // Stop checking
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flipCoin() {
    if (_controller.isAnimating) return;
    setState(() {
      _result = null;
      _isFlipping = true;
    });
    // Store result key or value? UI updates based on _isHeads in build.
    // simpler to just trigger animation.
    _controller.forward(from: 0).then((_) {
      setState(() {
        // Result string generated in build based on _isHeads
        _result = "DONE"; 
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Update result text dynamically based on state
    String? displayResult;
    if (_result != null) {
      displayResult = _isHeads ? l10n.coinHeads : l10n.coinTails;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final angle = _controller.value * pi * 10; // 5 rotations
              return Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateX(angle),
                alignment: Alignment.center,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isHeads ? AppColors.primary : AppColors.secondary,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      _isHeads ? LucideIcons.smile : LucideIcons.gem,
                      size: 64,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 48),
          if (displayResult != null)
            Text(
              displayResult,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
            )
          else
            Text(
              l10n.tapToFlip,
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: _flipCoin,
            icon: const Icon(LucideIcons.refreshCcw),
            label: Text(l10n.flipCoinBtn),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
          ),
        ],
      ),
    );
  }
}

class ThinkingTimer extends StatefulWidget {
  const ThinkingTimer({super.key});

  @override
  State<ThinkingTimer> createState() => _ThinkingTimerState();
}

class _ThinkingTimerState extends State<ThinkingTimer> {
  Timer? _timer;
  int _secondsRemaining = 120; // 2 minutes
  bool _isRunning = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_secondsRemaining > 0) {
          setState(() => _secondsRemaining--);
        } else {
          _timer?.cancel();
          setState(() => _isRunning = false);
          // Simple completion viberation or sound could go here
        }
      });
    }
    setState(() => _isRunning = !_isRunning);
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _secondsRemaining = 120;
      _isRunning = false;
    });
  }

  String _formatTime(int seconds) {
    int m = seconds ~/ 60;
    int s = seconds % 60;
    return "$m:${s.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            l10n.timerInstruction,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 48),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 200,
                height: 200,
                child: CircularProgressIndicator(
                  value: _secondsRemaining / 120,
                  strokeWidth: 12,
                  backgroundColor: Theme.of(context).dividerColor.withOpacity(0.1),
                  color: AppColors.primary,
                  strokeCap: StrokeCap.round,
                ),
              ),
              Text(
                _formatTime(_secondsRemaining),
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontFeatures: [const FontFeature.tabularFigures()],
                    ),
              ),
            ],
          ),
          const SizedBox(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filled(
                onPressed: _toggleTimer,
                iconSize: 32,
                padding: const EdgeInsets.all(16),
                icon: Icon(_isRunning ? LucideIcons.pause : LucideIcons.play),
              ),
              const SizedBox(width: 24),
              IconButton.filledTonal(
                onPressed: _resetTimer,
                iconSize: 32,
                padding: const EdgeInsets.all(16),
                icon: const Icon(LucideIcons.rotateCcw),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
