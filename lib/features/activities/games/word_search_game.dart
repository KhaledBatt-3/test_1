import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

import '../../../../core/widgets/premium_background.dart';
import '../../../../l10n/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/points_provider.dart';

class WordSearchGame extends ConsumerStatefulWidget {
  const WordSearchGame({super.key});

  @override
  ConsumerState<WordSearchGame> createState() => _WordSearchGameState();
}

class _WordSearchGameState extends ConsumerState<WordSearchGame> {
  final List<String> _words = ["CALM", "BREATHE", "PEACE", "JOY"];
  final int _gridSize = 8;
  late List<List<String>> _grid;
  final Set<int> _selectedIndices = {};
  final Set<int> _foundIndices = {};
  int? _dragStartIndex;
  bool _pointsAwarded = false;

  @override
  void initState() {
    super.initState();
    _generateGrid();
  }

  void _generateGrid() {
    // Simple static generation for demo or random
    // For simplicity, hardcoded accessible grid for now or random placement logic
    // Let's do a semi-random fill to ensure words are there.
    _grid = List.generate(_gridSize, (_) => List.filled(_gridSize, ''));
    
    // Horizontal placement for simplicity in this mini-version
    _placeWord("CALM", 0, 0, 1, 0);
    _placeWord("BREATHE", 2, 0, 1, 0); // Row 2
    _placeWord("PEACE", 4, 1, 1, 0); // Row 4
    _placeWord("JOY", 6, 2, 0, 1); // Row 6, vertical? let's stick to horizontal for easy mvp
    
    // Fill rest
    final letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    for (int y = 0; y < _gridSize; y++) {
      for (int x = 0; x < _gridSize; x++) {
        if (_grid[y][x] == '') {
          _grid[y][x] = letters[x % letters.length]; // Pseudo random
        }
      }
    }
  }

  void _placeWord(String word, int row, int col, int dx, int dy) {
    for (int i = 0; i < word.length; i++) {
      if (row < _gridSize && col < _gridSize) {
         _grid[row][col] = word[i];
         row += dy;
         col += dx;
      }
    }
  }
  
  void _onPanStart(DragStartDetails details) {
    _dragStartIndex = _getIndexFromOffset(details.localPosition);
    if (_dragStartIndex != null) {
      setState(() {
        _selectedIndices.clear();
        _selectedIndices.add(_dragStartIndex!);
      });
    }
  }

  void _onPanUpdate(DragUpdateDetails details) {
    final index = _getIndexFromOffset(details.localPosition);
    if (index != null && _dragStartIndex != null) {
      // Draw line from start to current
      setState(() {
        _selectedIndices.clear();
        _calculateSelection(_dragStartIndex!, index);
      });
    }
  }


  
  // Track found words properly
  final Set<String> _foundWordsList = {};

  void _onPanEnd(DragEndDetails details) {
      // Check if selected word matches any target
      final selectedWord = _getSelectedWord();
      if (_words.contains(selectedWord)) {
          setState(() {
              _foundIndices.addAll(_selectedIndices);
              _selectedIndices.clear();
              _foundWordsList.add(selectedWord);
          });
          final l10n = AppLocalizations.of(context)!;
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${l10n.gameFoundWord} $selectedWord!"), duration: const Duration(milliseconds: 500)));
          
          if (_foundWordsList.length == _words.length && !_pointsAwarded) {
              _pointsAwarded = true;
              ref.read(pointsProvider.notifier).addPoints(50);
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(l10n.gameWonTitle),
                  content: Text("${l10n.gameFindAllWords}\n\n${l10n.gamePointsEarned(50)}"),
                  actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.gameAwesome))]
                )
              );
          }
      } else {
           setState(() {
              _selectedIndices.clear();
          });
      }
      _dragStartIndex = null;
  }

  
  void _calculateSelection(int start, int end) {
      // Calculate indicies between start and end (linear)
      // Convert to (x,y)
      int startY = start ~/ _gridSize;
      int startX = start % _gridSize;
      int endY = end ~/ _gridSize;
      int endX = end % _gridSize;
      
      // Determine direction
      int dx = 0;
      int dy = 0;
      
      if (startX == endX) dy = endY > startY ? 1 : -1;
      else if (startY == endY) dx = endX > startX ? 1 : -1;
      else {
          // Diagonal? Simplify to orthogonal for MVP
          return; 
      }
      
      int len = (dx != 0 ? (endX - startX).abs() : (endY - startY).abs());
      
      for(int i=0; i<=len; i++) {
          int cx = startX + (dx * i);
          int cy = startY + (dy * i);
          _selectedIndices.add(cy * _gridSize + cx);
      }
  }
  
  String _getSelectedWord() {
      // Sort indices
      final list = _selectedIndices.toList()..sort();
      String s = "";
      for (var idx in list) {
          int y = idx ~/ _gridSize;
          int x = idx % _gridSize;
          s += _grid[y][x];
      }
      return s;
  }

  int? _getIndexFromOffset(Offset offset) {
    final gridSize = MediaQuery.of(context).size.width - 48; // Padding
    final cellSize = gridSize / _gridSize;
    // Offset relative to grid widget
    // We assume the grid starts at some known pos, but let's assume usage in a Builder/LayoutBuilder or safe area.
    // Actually, GridView handles taps, but for dragging across cells we need coord mapping.
    // Let's just use the GridView item count and layout.
    // Simpler: Use GestureDetector on Parent and math.
    
    // Offset passed here is local to the Container wrapping the grid
    double x = offset.dx;
    double y = offset.dy;
    
    int col = (x / cellSize).floor();
    int row = (y / cellSize).floor();
        if (row >= 0 && row < _gridSize && col >= 0 && col < _gridSize) {
        return row * _gridSize + col;
      }
      return null;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width - 48;
    // final cellSize = width / _gridSize; // Unused
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(l10n.gameWordSearch),
          backgroundColor: Colors.transparent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Wrap(
                spacing: 12,
                children: _words.map((w) {
                   // Check if found to strike through? For now just list.
                   return Chip(
                     label: Text(w),
                     backgroundColor: Theme.of(context).cardColor,
                   );
                }).toList(),
              ),
              const Spacer(),
              GestureDetector(
                  onPanStart: _onPanStart,
                  onPanUpdate: _onPanUpdate,
                  onPanEnd: _onPanEnd,
                  child: Container(
                    width: width,
                    height: width,
                    color: Colors.transparent, // Capture touches
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _gridSize * _gridSize,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _gridSize),
                      itemBuilder: (context, index) {
                           int y = index ~/ _gridSize;
                           int x = index % _gridSize;
                           bool isSelected = _selectedIndices.contains(index);
                           bool isFound = _foundIndices.contains(index);
                           
                           return Container(
                               decoration: BoxDecoration(
                                   border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                                   color: isFound ? Colors.green.withValues(alpha: 0.3) : (isSelected ? AppColors.primary.withValues(alpha: 0.3) : Theme.of(context).cardColor),
                               ),
                               child: Center(
                                   child: Text(
                                       _grid[y][x],
                                       style: TextStyle(
                                         fontWeight: FontWeight.bold,
                                         color: isDark ? Colors.white : Colors.black87,
                                       ),
                                   )
                               ),
                           );
                      },
                    ),
                  ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
