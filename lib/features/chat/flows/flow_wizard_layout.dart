import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/widgets/premium_background.dart';
import '../../../../core/widgets/bouncing_button.dart';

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
        toolbarHeight: 48, // Standard minimum touch target size (Accessibility/Material/iOS safe area)
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color),
          onPressed: () => Navigator.of(context).pop(),
          // Removed manual padding/constraints to ensure 48x48 hit target
        ),
        actions: actions,
        title: Text(
          "Step $currentStep of $totalSteps",
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7), 
            fontSize: 14, // Standard readable size
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: currentStep / totalSteps,
            backgroundColor: Theme.of(context).dividerColor.withOpacity(0.2),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 4,
          ),
        ),
      ),
      body: PremiumBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 16), // Reduced to 16 per user request to minimize negative space
            child: Column(
              children: [
                // Progress Bar removed from here
              
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  reverseDuration: const Duration(milliseconds: 200), // Smoother exit
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  layoutBuilder: (currentChild, previousChildren) {
                    return Stack(
                      alignment: Alignment.topCenter, // Ensure top alignment
                      children: <Widget>[
                        ...previousChildren,
                        if (currentChild != null) currentChild,
                      ],
                    );
                  },
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.0, 0.05), // Subtle slide from slightly below
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: SingleChildScrollView(
                    key: ValueKey<int>(currentStep), // Crucial for AnimatedSwitcher to detect change
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24), // Reduced top padding to 0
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
              ),
              
              // Bottom Buttons
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    if (onBack != null)
                      BouncingButton(
                        onTap: onBack!,
                        child: TextButton(
                          onPressed: onBack,
                          child: Text(
                            l10n.back, 
                            style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7))
                          ),
                        ),
                      ),
                    const Spacer(),
                    BouncingButton(
                      onTap: isNextEnabled ? (onNext ?? () {}) : () {},
                      child: ElevatedButton(
                        onPressed: isNextEnabled ? onNext : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isNextEnabled ? AppColors.primary : Theme.of(context).disabledColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Text(nextLabel, style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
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
