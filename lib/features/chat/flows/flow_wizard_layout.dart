import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/widgets/premium_background.dart';

class FlowWizardLayout extends StatelessWidget {
  final String title;
  final int currentStep;
  final int totalSteps;
  final Widget content;
  final VoidCallback? onBack;
  final VoidCallback? onNext;
  final String nextLabel;
  final bool isNextEnabled;
  final List<Widget>? actions;

  const FlowWizardLayout({
    super.key,
    required this.title,
    required this.currentStep,
    required this.totalSteps,
    required this.content,
    this.onBack,
    this.onNext,
    this.nextLabel = "Next",
    this.isNextEnabled = true,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.transparent, // Transparent to show PremiumBackground
      extendBodyBehindAppBar: true, // Fix black background bug
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: actions,
        title: Text(
          "Step $currentStep of $totalSteps",
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7), 
            fontSize: 14
          ),
        ),
        centerTitle: true,
      ),
      body: PremiumBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: kToolbarHeight), // Avoid overlap
            child: Column(
              children: [
                // Progress Bar
                LinearProgressIndicator(
                  value: currentStep / totalSteps,
                  backgroundColor: Theme.of(context).dividerColor.withOpacity(0.2),
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                  minHeight: 4,
                ),
              
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 24),
                      content,
                    ],
                  ),
                ),
              ),
              
              // Bottom Buttons
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    if (onBack != null)
                      TextButton(
                        onPressed: onBack,
                        child: Text(
                          l10n.back, 
                          style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7))
                        ),
                      ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: isNextEnabled ? onNext : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isNextEnabled ? AppColors.primary : Theme.of(context).disabledColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: Text(nextLabel, style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
