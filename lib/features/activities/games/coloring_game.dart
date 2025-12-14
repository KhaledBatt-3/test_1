import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:audioplayers/audioplayers.dart';


import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/points_provider.dart';
import '../../../../core/widgets/premium_background.dart';
import '../../../../l10n/app_localizations.dart';

class ColoringGame extends ConsumerStatefulWidget {
  const ColoringGame({super.key});

  @override
  ConsumerState<ColoringGame> createState() => _ColoringGameState();
}

class _ColoringGameState extends ConsumerState<ColoringGame> {
  Color _selectedColor = Colors.blue;
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  // Simple state for 8 sectors + center
  List<Color?> sectorColors = List.filled(8, null); // 8 slices
  Color? centerColor;
  bool _pointsAwarded = false;
  
  final List<Color> palette = [
    Colors.red, Colors.orange, Colors.amber, Colors.green, 
    Colors.teal, Colors.blue, Colors.indigo, Colors.purple, 
    Colors.pink, Colors.brown, Colors.grey,
  ];

  void _onSectorTap(int index) async {
      HapticFeedback.selectionClick();
      await _playClickSound();
      setState(() {
        sectorColors[index] = _selectedColor;
      });
      _checkCompletion();
  }

  void _onCenterTap() async {
    HapticFeedback.selectionClick();
    await _playClickSound();
    setState(() {
      centerColor = _selectedColor;
    });
    _checkCompletion();
  }
  
  void _checkCompletion() {
      if (centerColor != null && sectorColors.every((c) => c != null)) {
          if (!_pointsAwarded) {
              _pointsAwarded = true;
              ref.read(pointsProvider.notifier).addPoints(30);
              final l10n = AppLocalizations.of(context)!;
              ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(
                      content: Text("${l10n.gameBeautifulArt} ${l10n.gamePointsEarned(30)}"),
                      backgroundColor: Colors.purpleAccent,
                  )
              );
          }
      }
  }
  
  Future<void> _playClickSound() async {
     try {
        await _audioPlayer.stop(); 
        await _audioPlayer.play(AssetSource('audio/brush.mp3'), volume: 0.3);
      } catch (e) {
        debugPrint("Audio error: $e");
      }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
  
  void _reset() {
      setState(() {
          sectorColors = List.filled(8, null);
          centerColor = null;
          _pointsAwarded = false;
      });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(l10n.gameColoring),
          backgroundColor: Colors.transparent,
          actions: [
            IconButton(
              icon: const Icon(LucideIcons.rotateCcw),
              onPressed: _reset,
            )
          ],
        ),
        body: Column(
          children: [
            const Spacer(),
            // Mandala Widget
            GestureDetector(
                onTapUp: (details) {
                    _handleTap(details.localPosition, MediaQuery.of(context).size.width);
                },
                child: CustomPaint(
                    size: const Size(300, 300),
                    painter: MandalaPainter(sectorColors, centerColor),
                ),
            ),
            const Spacer(),
            // Palette
            Container(
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: palette.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                      final color = palette[index];
                      final isSelected = _selectedColor == color;
                      return GestureDetector(
                          onTap: () async {
                              HapticFeedback.selectionClick();
                              await _playClickSound();
                              setState(() {
                                  _selectedColor = color;
                              });
                          },
                          child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: isSelected ? 48 : 40,
                              height: isSelected ? 48 : 40,
                              decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                  border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
                                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 4)]
                              ),
                          ),
                      );
                  },
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  void _handleTap(Offset localPosition, double width) {
    // We hardcoded size 300 above, so let's use 300 relative to tap? 
    // Actually the tap details are local to the CustomPaint which is 300x300.
    // So width should be 300.
    width = 300;
    
    final center = Offset(width / 2, width / 2);
    final touch = localPosition;
    
    // Check center
    if ((touch - center).distance < width / 6) {
        _onCenterTap();
        return;
    }
    
    // Calculate angle for sectors
    // Simplified usage of Offset.direction
    double direction = (touch - center).direction; // -pi to pi
    // Normalize to 0 - 2pi
    if (direction < 0) direction += 2 * 3.14159;
    
    // 8 sectors = pi/4 each
    // Shift by half sector to align? Or just standard? Standard is fine.
    int sectorIndex = (direction / (3.14159 / 4)).floor() % 8;
    _onSectorTap(sectorIndex);
  }


}

class MandalaPainter extends CustomPainter {
    final List<Color?> sectorColors;
    final Color? centerColor;
    
    MandalaPainter(this.sectorColors, this.centerColor);

    @override
    void paint(Canvas canvas, Size size) {
        final center = Offset(size.width / 2, size.height / 2);
        final radius = size.width / 2;
        final innerRadius = radius / 3;
        
        final linePaint = Paint()
          ..color = Colors.black
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3;

        // Draw Sectors
        final rect = Rect.fromCircle(center: center, radius: radius);
        for (int i = 0; i < 8; i++) {
            final startAngle = i * (3.14159 / 4);
            final sweepAngle = 3.14159 / 4;
            
            final fillPaint = Paint()
              ..color = sectorColors[i] ?? Colors.white
              ..style = PaintingStyle.fill;
              
            canvas.drawArc(rect, startAngle, sweepAngle, true, fillPaint);
            canvas.drawArc(rect, startAngle, sweepAngle, true, linePaint);
        }
        
        // Draw Center
        final centerPaint = Paint()
          ..color = centerColor ?? Colors.white
          ..style = PaintingStyle.fill;
        canvas.drawCircle(center, innerRadius, centerPaint);
        canvas.drawCircle(center, innerRadius, linePaint);
    }

    @override
    bool shouldRepaint(covariant MandalaPainter oldDelegate) {
        return true;
    }
}
