import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_app_bar.dart';
import '../../l10n/app_localizations.dart';
import 'activity_detail_page.dart';
import 'games/bubble_pop_game.dart';
import 'games/coloring_game.dart';
import 'games/word_search_game.dart';
import 'games/maze_game.dart';
import 'games/sudoku_game.dart';
import 'games/iq_puzzle_game.dart';

class ActivitiesPage extends StatelessWidget {
  const ActivitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Placeholder random topic from "Us to Him"
    final dailyTopic = {
      "title": l10n.dailyTopicTitle,
      "content": "Today, try to find a moment of absolute stillness. In the chaos of daily tasks, a single minute of silence can reset your entire nervous system. You are doing enough.",
      "author": "Antigravity Team"
    };

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomAppBar(),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.activitiesTitle,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.activitiesSubtitle,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: 32),

                // Daily Topic Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withOpacity(0.8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(LucideIcons.sparkles, color: Colors.white, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            l10n.dailyTopicTitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        dailyTopic['title']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        dailyTopic['content']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "- ${dailyTopic['author']}",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),

                // Relax & Play Section
                Text(
                  l10n.relaxAndPlayTitle,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                SizedBox(
                  height: 160,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                       _buildGameCard(
                         context,
                         l10n.gameBubblePop,
                         l10n.gameBubblePopDesc,
                         LucideIcons.circle,
                         Colors.pinkAccent,
                         () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BubblePopGame()))
                       ),
                       const SizedBox(width: 16),
                       _buildGameCard(
                         context,
                         l10n.gameWordSearch,
                         l10n.gameFocusDesc,
                         LucideIcons.search,
                         Colors.blueAccent,
                         () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WordSearchGame()))
                       ),
                       const SizedBox(width: 16),
                        _buildGameCard(
                         context,
                         l10n.gameMaze,
                         l10n.gameMazeDesc,
                         LucideIcons.map,
                         Colors.greenAccent,
                         () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MazeGame()))
                       ),
                       const SizedBox(width: 16),
                       _buildGameCard(
                         context,
                         l10n.gameSudoku,
                         l10n.gameSudokuDesc,
                         LucideIcons.grid,
                         Colors.orangeAccent,
                         () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SudokuGame()))
                       ),
                       const SizedBox(width: 16),
                       _buildGameCard(
                         context,
                         l10n.gameIQPuzzle,
                         l10n.gameIQDesc,
                         LucideIcons.lightbulb,
                         Colors.purpleAccent,
                         () => Navigator.push(context, MaterialPageRoute(builder: (_) => const IQPuzzleGame()))
                       ),
                       const SizedBox(width: 16),
                       _buildGameCard(
                         context,
                         l10n.gameColoring,
                         l10n.gameColoringDesc,
                         LucideIcons.palette,
                         Colors.purpleAccent,
                         () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ColoringGame()))
                       ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
                
                Text(
                  l10n.exploreTitle,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Placeholder List
                _buildActivityItem(
                  context, 
                  l10n.exploreAnxietyTitle, 
                  l10n.exploreAnxietyDesc,
                  LucideIcons.brainCircuit, 
                  Colors.orange
                ),
                const SizedBox(height: 12),
                _buildActivityItem(
                  context, 
                  l10n.exploreSleepTitle, 
                  l10n.exploreSleepDesc,
                  LucideIcons.moon, 
                  Colors.indigo
                ),
                const SizedBox(height: 12),
                _buildActivityItem(
                  context, 
                  l10n.exploreBreathTitle, 
                  l10n.exploreBreathDesc,
                  LucideIcons.wind, 
                  Colors.teal
                ),
                const SizedBox(height: 100), // Bottom padding
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameCard(BuildContext context, String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 140,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
  }

  Widget _buildActivityItem(BuildContext context, String title, String content, IconData icon, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
         Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ActivityDetailPage(
              title: title,
              content: content,
              icon: icon,
              color: color,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
           boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(LucideIcons.chevronRight, color: Theme.of(context).disabledColor),
          ],
        ),
      ),
    );
  }
}
