import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/points_provider.dart';
import '../../../../core/widgets/premium_background.dart';
import '../../../../l10n/app_localizations.dart';

class IQPuzzleGame extends ConsumerStatefulWidget {
  const IQPuzzleGame({super.key});

  @override
  ConsumerState<IQPuzzleGame> createState() => _IQPuzzleGameState();
}

class _IQPuzzleGameState extends ConsumerState<IQPuzzleGame> {
  // Simple "Which shape is next?" or "Identify components"
  // For MVP, "Which piece completes the square?"
  bool _pointsAwarded = false;
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(l10n.gameIQPuzzle), backgroundColor: Colors.transparent),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
              children: [
                   Text(
                      l10n.gameIQPuzzleQuestion,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 40),
                  // Main Shape (Circle with missing quarter)
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)]
                    ),
                    padding: const EdgeInsets.all(20),
                    child: CustomPaint(
                        size: const Size(150, 150),
                        painter: _IncompleteShapePainter(),
                    ),
                  ),
                  const Spacer(),
                  Text(l10n.gameSelectPiece, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 20),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                          _buildOption(1, false),
                          _buildOption(2, true), // Correct
                          _buildOption(3, false),
                      ],
                  ),
                  const Spacer(),
              ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildOption(int id, bool isCorrect) {
      return GestureDetector(
          onTap: () {
              if (isCorrect) {
                  if (!_pointsAwarded) {
                      _pointsAwarded = true;
                      ref.read(pointsProvider.notifier).addPoints(20);
                  }
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${AppLocalizations.of(context)!.gameWonTitle} ${AppLocalizations.of(context)!.gamePointsEarned(20)}")));
              } else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.tryAgain)));
              }
          },
          child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
              ),
              child: CustomPaint(
                  painter: _PiecePainter(id),
              ),
          ),
      );
  }
}

class _IncompleteShapePainter extends CustomPainter {
    @override
    void paint(Canvas canvas, Size size) {
        final paint = Paint()
          ..color = AppColors.primary
          ..style = PaintingStyle.fill;
          
        // Draw 3 quarters of a circle
        canvas.drawArc(
            Rect.fromLTWH(0, 0, size.width, size.height),
            0, // Start
            4.71, // 270 degrees in radians (3 * pi / 2)
            true, // Use center
            paint
        );
    }
    @override
    bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PiecePainter extends CustomPainter {
    final int id;
    _PiecePainter(this.id);
    
    @override
    void paint(Canvas canvas, Size size) {
        final paint = Paint()
          ..color = AppColors.primary
          ..style = PaintingStyle.fill;
        
        double center = size.width / 2;
        
        if (id == 1) {
            // Triangle
             Path path = Path();
             path.moveTo(center, 10);
             path.lineTo(10, size.height-10);
             path.lineTo(size.width-10, size.height-10);
             path.close();
             canvas.drawPath(path, paint);
        } else if (id == 2) {
             // Quarter Circle (Correct)
             canvas.drawArc(
                Rect.fromLTWH(10, 10, size.width-20, size.height-20),
                4.71, 
                1.57, // 90 deg
                true,
                paint
            );
        } else {
            // Square
            canvas.drawRect(Rect.fromLTWH(20, 20, size.width-40, size.height-40), paint);
        }
    }
    @override
    bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
