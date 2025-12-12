import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/providers/session_provider.dart';
import '../../core/providers/points_provider.dart';
import '../../core/widgets/premium_background.dart';
import '../../l10n/app_localizations.dart';

class LogMomentPage extends ConsumerStatefulWidget {
  const LogMomentPage({super.key});

  @override
  ConsumerState<LogMomentPage> createState() => _LogMomentPageState();
}

class _LogMomentPageState extends ConsumerState<LogMomentPage> {
  final TextEditingController _textController = TextEditingController();
  String _selectedMood = "Neutral";

  final List<Map<String, dynamic>> _moods = [
    {"key": "Great", "icon": LucideIcons.smile},
    {"key": "Neutral", "icon": LucideIcons.meh},
    {"key": "Anxious", "icon": LucideIcons.frown},
    {"key": "Tired", "icon": LucideIcons.batteryLow},
    {"key": "Angry", "icon": LucideIcons.flame},
  ];

  void _saveLog() {
    if (_textController.text.isEmpty) return;

    final entry = SessionEntry(
      timestamp: DateTime.now(),
      type: "quick_log",
      inputs: {
        "note": _textController.text,
        "mood": _selectedMood,
      },
      suggestedAction: "Logged: $_selectedMood",
    );
    ref.read(sessionProvider.notifier).addEntry(entry);
    ref.read(pointsProvider.notifier).addPoints(30);

    Navigator.of(context).pop();
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${AppLocalizations.of(context)!.logMomentSnack} +30 ${AppLocalizations.of(context)!.points}")));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(l10n.logMomentTitle, style: const TextStyle(color: AppColors.textPrimary)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: AppColors.textPrimary),
      ),
      body: PremiumBackground(
        child: SafeArea( // Added SafeArea since we extend body
          child: SingleChildScrollView( // Added scroll view
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                 Text(l10n.logMomentFeeling, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                 const SizedBox(height: 16),
                 Wrap(
                   spacing: 12,
                   runSpacing: 12,
                   children: _moods.map((m) => _buildMoodChip(m, l10n)).toList(),
                 ),
                 const SizedBox(height: 32),
                 Text(l10n.logMomentHappening, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                 const SizedBox(height: 12),
                 Center( // Center the constrained box
                   child: ConstrainedBox(
                     constraints: const BoxConstraints(maxWidth: 340), // Make narrower as requested
                     child: TextField(
                       controller: _textController,
                       maxLines: 6,
                       decoration: InputDecoration(
                         hintText: l10n.logMomentHint,
                         filled: true,
                         fillColor: Colors.white, // Keep white field on Premium BG
                         border: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(16),
                           borderSide: BorderSide.none,
                         ),
                       ),
                     ),
                   ),
                 ),
                 const SizedBox(height: 32),
                 ElevatedButton(
                   onPressed: _saveLog,
                   style: ElevatedButton.styleFrom(
                     backgroundColor: AppColors.primary,
                     foregroundColor: Colors.white,
                     padding: const EdgeInsets.all(16),
                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))
                   ),
                   child: Text(l10n.logMomentSave, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                 )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoodChip(Map<String, dynamic> mood, AppLocalizations l10n) {
    String label = mood['key'];
    if (label == "Great") label = l10n.moodGreat;
    if (label == "Neutral") label = l10n.moodNeutral;
    if (label == "Anxious") label = l10n.moodAnxious;
    if (label == "Tired") label = l10n.moodTired;
    if (label == "Angry") label = l10n.moodAngry;

    final isSelected = _selectedMood == mood['key'];
    return ChoiceChip(
      label: Text(label),
      avatar: Icon(mood['icon'], size: 16, color: isSelected ? Colors.white : AppColors.textPrimary),
      selected: isSelected,
      onSelected: (val) => setState(() => _selectedMood = mood['key']),
      selectedColor: AppColors.primary,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.textPrimary),
      elevation: 2,
    );
  }
}
