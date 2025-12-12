import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../core/theme/app_colors.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../l10n/app_localizations.dart';

class CalmResetPage extends StatefulWidget {
  const CalmResetPage({super.key});

  @override
  State<CalmResetPage> createState() => _CalmResetPageState();
}

class _CalmResetPageState extends State<CalmResetPage> with SingleTickerProviderStateMixin {
  late AudioPlayer _audioPlayer;
  Timer? _timer;
  int _secondsRemaining = 120; // 2 minutes
  bool _isPlaying = false;
  late AnimationController _animController;

  // Placeholder white noise URL (or potentially bundle an asset if possible, but URL safe for now)
  // Using a short, reliable white noise loop or similar nature sound.
  // This URL is a placeholder example. In a real app, use asset.
  // Using a publicly available creative commons sound link.
  final String _soundUrl = "https://actions.google.com/sounds/v1/water/waves_crashing_on_rock_beach.ogg"; 

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _animController = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);
    
    // Auto-start
    _togglePlay();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  void _togglePlay() async {
    // 1. Always cancel existing timer first to prevent race conditions
    _timer?.cancel();
    
    if (_isPlaying) {
      await _audioPlayer.pause();
      _animController.stop();
      setState(() => _isPlaying = false);
    } else {
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      // Play first, then start timer only if successful
      await _audioPlayer.play(UrlSource(_soundUrl));
      
      if (mounted) {
        _startTimer();
        _animController.repeat(reverse: true);
        setState(() => _isPlaying = true);
      }
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        _finish();
      }
    });
  }

  void _finish() {
    _timer?.cancel();
    _audioPlayer.stop();
    setState(() => _isPlaying = false);
    // Maybe show completion dialog?
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.calmResetSnack)));
  }

  String _formatTime(int seconds) {
    int m = seconds ~/ 60;
    int s = seconds % 60;
    return "$m:${s.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E), // Dark calming mode
      appBar: AppBar(
        leading: BackButton(color: Colors.white, onPressed: () => Navigator.of(context).pop()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.calmResetTitle, style: const TextStyle(color: Colors.white70, fontSize: 24, letterSpacing: 2)),
            const SizedBox(height: 16),
            Text(
              l10n.calmResetInstruction,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white30, fontSize: 14),
            ),
            const SizedBox(height: 60),
            
            // Visualizer Circle
            AnimatedBuilder(
              animation: _animController,
              builder: (context, child) {
                return Container(
                  width: 200 + (_animController.value * 20),
                  height: 200 + (_animController.value * 20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Colors.blue.withOpacity(0.3), Colors.purple.withOpacity(0.1), Colors.transparent],
                    ),
                    boxShadow: [
                         BoxShadow(color: Colors.blue.withOpacity(0.2), blurRadius: 40 + (_animController.value * 20))
                    ]
                  ),
                  child: Center(
                     child: Text(
                        _formatTime(_secondsRemaining),
                        style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w200),
                     ),
                  ),
                );
              }
            ),

            const SizedBox(height: 80),
            
            IconButton(
              iconSize: 64,
              icon: Icon(_isPlaying ? LucideIcons.pauseCircle : LucideIcons.playCircle, color: Colors.white),
              onPressed: _togglePlay,
            ),
             const SizedBox(height: 16),
             Text(_isPlaying ? l10n.calmResetBreathe : l10n.calmResetPaused, style: const TextStyle(color: Colors.white54)),
          ],
        ),
      ),
    );
  }
}
