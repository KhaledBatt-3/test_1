import 'package:flutter/material.dart';
import '../../../../core/widgets/premium_background.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/points_provider.dart';

class MazeGame extends ConsumerStatefulWidget {
  const MazeGame({super.key});

  @override
  ConsumerState<MazeGame> createState() => _MazeGameState();
}

class _MazeGameState extends ConsumerState<MazeGame> {
  // Simple maze grid 10x10. 1 is wall, 0 is path.
  // Start at (0,0), End at (9,9)
  final List<List<int>> _maze = [
    [0, 1, 0, 0, 0, 0, 1, 0, 0, 0],
    [0, 1, 0, 1, 1, 0, 1, 0, 1, 0],
    [0, 0, 0, 1, 0, 0, 0, 0, 1, 0],
    [1, 1, 0, 1, 0, 1, 1, 1, 1, 0],
    [0, 0, 0, 0, 0, 1, 0, 0, 0, 0],
    [0, 1, 1, 1, 1, 1, 0, 1, 1, 1],
    [0, 0, 0, 0, 0, 0, 0, 1, 0, 0],
    [1, 1, 1, 0, 1, 1, 0, 0, 0, 0],
    [0, 0, 0, 0, 1, 0, 0, 1, 1, 0],
    [0, 1, 1, 0, 0, 0, 0, 1, 0, 9], // 9 is Goal
  ];
  
  int _playerX = 0;
  int _playerY = 0;
  bool _pointsAwarded = false;

  void _move(int dx, int dy) {
    int newX = _playerX + dx;
    int newY = _playerY + dy;

    if (newY >= 0 && newY < 10 && newX >= 0 && newX < 10) {
      if (_maze[newY][newX] != 1) {
        setState(() {
          _playerX = newX;
          _playerY = newY;
        });
        
        if (_maze[newY][newX] == 9) {
           _showWinDialog();
        }
      }
    }
  }
  
  void _showWinDialog() {
       if (!_pointsAwarded) {
         _pointsAwarded = true;
         ref.read(pointsProvider.notifier).addPoints(20);
       }

       final l10n = AppLocalizations.of(context)!;
       showDialog(
          context: context,
          builder: (_) => AlertDialog(
              title: Text(l10n.gameEscaped),
              content: Text("${l10n.gameMazeContent}\n\n${l10n.gamePointsEarned(20)}"),
              actions: [
                  TextButton(onPressed: () { 
                      Navigator.pop(context);
                      Navigator.pop(context);
                  }, child: const Text("Done"))
              ]
          )
       );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    
    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(l10n.gameMaze), backgroundColor: Colors.transparent),
        body: Column(
          children: [
               Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(l10n.gameMazeInstruct, style: const TextStyle(fontSize: 16)),
              ),
              Expanded(
                  child: Center(
                      child: AspectRatio(
                          aspectRatio: 1,
                          child: GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 100,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 10),
                              itemBuilder: (context, index) {
                                  int y = index ~/ 10;
                                  int x = index % 10;
                                  
                                  if (x == _playerX && y == _playerY) {
                                      return Container(
                                          margin: const EdgeInsets.all(2),
                                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                                      );
                                  }
                                  
                                  if (_maze[y][x] == 1) {
                                      // Walls: white in dark mode, black in light mode, or card color?
                                      // Let's use a visible color. 
                                      return Container(
                                        margin: const EdgeInsets.all(1),
                                        decoration: BoxDecoration(
                                          color: isDark ? Colors.white.withValues(alpha: 0.5) : Colors.black87,
                                          borderRadius: BorderRadius.circular(4)
                                        ),
                                      );
                                  } else if (_maze[y][x] == 9) {
                                      return Container(
                                          color: Colors.green.withValues(alpha: 0.3),
                                          child: const Icon(Icons.flag, color: Colors.green),
                                      );
                                  }
                                  
                                  return Container(
                                      decoration: BoxDecoration(border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
                                  );
                              },
                          ),
                      ),
                  ),
              ),
              Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                           IconButton(onPressed: () => _move(-1, 0), icon: const Icon(Icons.arrow_back, size: 40)),
                           Column(
                               children: [
                                   IconButton(onPressed: () => _move(0, -1), icon: const Icon(Icons.arrow_upward, size: 40)),
                                   const SizedBox(height: 20),
                                   IconButton(onPressed: () => _move(0, 1), icon: const Icon(Icons.arrow_downward, size: 40)),
                               ]
                           ),
                           IconButton(onPressed: () => _move(1, 0), icon: const Icon(Icons.arrow_forward, size: 40)),
                      ],
                  ),
              )
          ],
        ),
      ),
    );
  }
}
