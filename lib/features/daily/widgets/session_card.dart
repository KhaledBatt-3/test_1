import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/session_provider.dart';

class SessionCard extends StatelessWidget {
  final SessionEntry session;

  const SessionCard({super.key, required this.session});

  IconData _getFlowIcon(String type) {
    switch (type) {
      case 'decision':
        return LucideIcons.puzzle;
      case 'looping':
        return LucideIcons.repeat;
      case 'worst_case':
        return LucideIcons.alertTriangle;
      case 'overwhelmed':
        return LucideIcons.waves;
      case 'sos':
        return LucideIcons.alertCircle;
      default:
        return LucideIcons.circle;
    }
  }

  String _formatFlowName(String type) {
    return type
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat('MMM d, y • h:mm a');

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => _SessionDetailDialog(session: session),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getFlowIcon(session.type),
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _formatFlowName(session.type),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          timeFormat.format(session.timestamp),
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    LucideIcons.chevronRight,
                    color: AppColors.textSecondary,
                    size: 20,
                  ),
                ],
              ),
              if (session.suggestedAction != null && session.suggestedAction!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.lightbulb,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          session.suggestedAction!,
                          style: TextStyle(
                            fontSize: 13,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionDetailDialog extends StatelessWidget {
  final SessionEntry session;

  const _SessionDetailDialog({required this.session});

  String _formatFlowName(String type) {
    return type
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat('MMMM d, y • h:mm a');
    final discovery = session.inputs['discovery'] as Map? ?? {}; // Safe cast

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Theme.of(context).cardColor,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Smart Note", style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      Text(_formatFlowName(session.type), style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
                ],
              ),
              const Divider(height: 32),
              
              // 1. Emotional Check-in
              if (discovery['emotion'] != null || discovery['bodyLocation'] != null) ...[
                _buildSectionTitle(context, LucideIcons.heart, "Emotional Check-in"),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      if (discovery['emotion'] != null) 
                         Row(children: [const Text("Feeling: ", style: TextStyle(fontWeight: FontWeight.bold)), Text(discovery['emotion'].toString())]),
                      if (discovery['bodyLocation'] != null && discovery['bodyLocation'].toString().isNotEmpty)
                         Padding(
                           padding: const EdgeInsets.only(top: 8.0),
                           child: Row(children: [const Text("Body Sensation: ", style: TextStyle(fontWeight: FontWeight.bold)), Text(discovery['bodyLocation'].toString())]),
                         ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // 2. The Situation / Insight
              if (discovery['sentence'] != null && discovery['sentence'].toString().isNotEmpty) ...[
                 _buildSectionTitle(context, LucideIcons.brainCircuit, "Key Insight"),
                 Container(
                   margin: const EdgeInsets.only(bottom: 24),
                   padding: const EdgeInsets.all(16),
                   decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(12)),
                   child: Text(discovery['sentence'].toString(), style: const TextStyle(fontStyle: FontStyle.italic)),
                 ),
              ],

              // 3. Action Plan
               _buildSectionTitle(context, LucideIcons.footprints, "Action Plan"),
               Container(
                 padding: const EdgeInsets.all(16),
                 decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                 child: Row(
                   children: [
                      Icon(LucideIcons.checkCircle, color: AppColors.primary, size: 20),
                      const SizedBox(width: 12),
                      Expanded(child: Text(session.suggestedAction ?? "Small step completed.", style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary))),
                 ],
                 ),
               ),
               
               const SizedBox(height: 24),
               Text(timeFormat.format(session.timestamp), textAlign: TextAlign.center, style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
