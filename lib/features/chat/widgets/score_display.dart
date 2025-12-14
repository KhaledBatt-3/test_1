import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

class ScoreDisplay extends StatelessWidget {
  const ScoreDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          AppLocalizations.of(context)!.homeScoreTitle,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "87",
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            fontSize: 96, // Bigger than displayLarge default
            height: 1.0,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          AppLocalizations.of(context)!.homeScoreGreat,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
