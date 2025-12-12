import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/session_provider.dart';
import '../session_details_page.dart';
import '../../../../l10n/app_localizations.dart';

class DailyTimeline extends ConsumerWidget {
  const DailyTimeline({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Filter for today only
    final today = DateTime.now();
    final l10n = AppLocalizations.of(context)!;
    final sessions = ref.watch(sessionProvider);
    final todaysSessions = sessions.where((s) => 
      s.timestamp.year == today.year && 
      s.timestamp.month == today.month && 
      s.timestamp.day == today.day
    ).toList();
    
    // Sort by latest first (descending)
    final sortedSessions = todaysSessions..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.todaysTimeline,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          if (sortedSessions.isEmpty)
             _buildEmptyState(context, l10n)
          else
            ...sortedSessions.map((s) => _buildTimelineItem(
              context,
              DateFormat('HH:mm').format(s.timestamp), 
              s.prettyType,
              s,
            )),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.5)),
      ),
      child: Center(
        child: Column(
          children: [
             Icon(Icons.history, size: 48, color: Theme.of(context).disabledColor),
             const SizedBox(height: 12),
             Text(
               l10n.noEntriesYet, 
               style: TextStyle(color: Theme.of(context).disabledColor, fontWeight: FontWeight.w500)
             ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(BuildContext context, String time, String title, SessionEntry session) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 0),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Time Column
            SizedBox(
              width: 50,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  time,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ),
            const SizedBox(width: 12),
            
            // Timeline Line & Icon
            Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 16),
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 4, spreadRadius: 1),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 2,
                    color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),

            // Content Card
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24, top: 0),
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SessionDetailsPage(session: session)),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        _getIconForType(session.type),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              if (session.suggestedAction != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(
                                    session.suggestedAction!,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, size: 20, color: AppColors.textSecondary),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getIconForType(String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'decision':
        icon = Icons.psychology;
        color = Colors.purple;
        break;
      case 'voice_journal':
      case 'vent':
        icon = Icons.mic;
        color = Colors.blue;
        break;
      case 'quick_log':
        icon = Icons.bolt;
        color = Colors.orange;
        break;
      case 'looping':
      case 'worst_case':
        icon = Icons.loop;
        color = Colors.teal;
        break;
      case 'sos':
         icon = Icons.favorite;
         color = Colors.red;
         break;
      default:
        icon = Icons.circle;
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }
}
