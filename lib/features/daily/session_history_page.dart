import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/providers/session_provider.dart';
import '../../core/theme/app_colors.dart';
import 'widgets/session_card.dart';
import '../../l10n/app_localizations.dart';

class SessionHistoryPage extends ConsumerWidget {
  const SessionHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(sessionProvider);
    final sortedSessions = [...sessions]..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sessionHistory),
        actions: [
          if (sessions.isNotEmpty)
            IconButton(
              icon: const Icon(LucideIcons.trash2),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(l10n.clearHistory),
                    content: Text(l10n.clearHistoryConfirm),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(l10n.cancel),
                      ),
                      TextButton(
                        onPressed: () {
                          ref.read(sessionProvider.notifier).clearAll();
                          Navigator.pop(context);
                        },
                        child: Text(l10n.clearAll, style: const TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: sessions.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Icon(LucideIcons.fileText, size: 64, color: AppColors.textSecondary),
                   const SizedBox(height: 16),
                   Text(
                    l10n.noSessionsYet,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                   const SizedBox(height: 8),
                   Text(
                    l10n.completeFlowHistoryHint,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: sortedSessions.length,
              itemBuilder: (context, index) {
                final session = sortedSessions[index];
                return SessionCard(session: session);
              },
            ),
    );
  }
}
