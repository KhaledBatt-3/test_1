import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/points_provider.dart';
import '../../../../core/widgets/premium_background.dart';
import '../../../../l10n/app_localizations.dart';

class SudokuGame extends ConsumerStatefulWidget {
  const SudokuGame({super.key});

  @override
  ConsumerState<SudokuGame> createState() => _SudokuGameState();
}

class _SudokuGameState extends ConsumerState<SudokuGame> {
  // 4x4 Sudoku
  // 0 = empty
  late List<List<int>> _board;
  final List<List<int>> _solution = [
    [1, 2, 3, 4],
    [3, 4, 1, 2],
    [2, 1, 4, 3],
    [4, 3, 2, 1],
  ];
  final List<List<bool>> _isFixed = [
    [true, false, true, false],
    [false, true, false, true],
    [true, false, true, false],
    [false, true, false, true], // Pattern
  ];
  
  int _selectedRow = -1;
  int _selectedCol = -1;
  bool _pointsAwarded = false;

  @override
  void initState() {
    super.initState();
    _resetBoard();
  }
  
  void _resetBoard() {
      _board = [
        [1, 0, 3, 0],
        [0, 4, 0, 2],
        [2, 0, 4, 0],
        [0, 3, 0, 1],
      ];
      _pointsAwarded = false;
  }

  void _onCellTap(int row, int col) {
      if (!_isFixed[row][col]) {
          setState(() {
              _selectedRow = row;
              _selectedCol = col;
          });
      }
  }
  
  void _onNumberInput(int num) {
      if (_selectedRow != -1 && _selectedCol != -1) {
          setState(() {
              _board[_selectedRow][_selectedCol] = num;
              // Check if board complete
              _checkWin();
          });
      }
  }
  
  void _checkWin() {
      bool complete = true;
      for(int i=0; i<4; i++) {
          for(int j=0; j<4; j++) {
              if (_board[i][j] != _solution[i][j]) {
                  complete = false;
                  break;
              }
          }
      }
      
      if (complete) {
          if (!_pointsAwarded) {
              _pointsAwarded = true;
              ref.read(pointsProvider.notifier).addPoints(50);
          }
          
          final l10n = AppLocalizations.of(context)!;
          showDialog(
             context: context,
             builder: (_) => AlertDialog(
                 title: Text(l10n.gameSudokuSolved),
                 content: Text("${l10n.gameSudokuContent}\n\n${l10n.gamePointsEarned(50)}"),
                 actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.gotIt))]
             )
          );
      }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    
    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(l10n.gameSudoku), backgroundColor: Colors.transparent),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(border: Border.all(color: isDark ? Colors.white : Colors.black, width: 2)),
                    child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 16,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                        itemBuilder: (context, index) {
                            int r = index ~/ 4;
                            int c = index % 4;
                            int val = _board[r][c];
                            bool isSelected = (r == _selectedRow && c == _selectedCol);
                            
                            return GestureDetector(
                                onTap: () => _onCellTap(r, c),
                                child: Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        color: isSelected ? AppColors.primary.withValues(alpha: 0.3) : (
                                            _isFixed[r][c] ? Colors.grey.withValues(alpha: 0.2) : (isDark ? Colors.grey.shade800 : Colors.white)
                                        )
                                    ),
                                    child: Center(
                                        child: Text(
                                            val == 0 ? "" : val.toString(),
                                            style: TextStyle(
                                                fontSize: 24, 
                                                fontWeight: _isFixed[r][c] ? FontWeight.bold : FontWeight.normal,
                                                color: isDark ? Colors.white : Colors.black
                                            ),
                                        )
                                    ),
                                ),
                            );
                        },
                    ),
                ),
                const SizedBox(height: 20),
                // Number pad
                Wrap(
                    spacing: 12,
                    children: List.generate(4, (index) {
                        int num = index + 1;
                        return ElevatedButton(
                            onPressed: () => _onNumberInput(num),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: isDark ? Colors.grey.shade800 : Colors.white,
                                foregroundColor: isDark ? Colors.white : Colors.black
                            ),
                            child: Text(num.toString(), style: const TextStyle(fontSize: 20)),
                        );
                    }),
                ),
                 const SizedBox(height: 20),
                 TextButton(onPressed: () {
                     setState(() {
                         if (_selectedRow != -1 && _selectedCol != -1 && !_isFixed[_selectedRow][_selectedCol]) {
                            _board[_selectedRow][_selectedCol] = 0; 
                         }
                     });
                 }, child: const Text("Clear Cell")),
            ],
          ),
        ),
      ),
    );
  }
}
