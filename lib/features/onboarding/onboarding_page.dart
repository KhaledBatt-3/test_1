import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/services/storage_service.dart';
import '../../core/services/storage_service.dart';
import '../../main_scaffold.dart';
import '../../l10n/app_localizations.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int _step = 0;
  final TextEditingController _nameController = TextEditingController();
  String _vibe = "";

  void _next() async {
    if (_step == 1 && _nameController.text.trim().isEmpty) {
        return; // Require name
    }

    if (_step < 2) {
      setState(() => _step++);
    } else {
      // Finish
      await StorageService().setUserName(_nameController.text.trim());
      await StorageService().setOnboardingComplete(true);
      
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainScaffold()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              
              // Animated Content Switcher
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: _buildStepContent(),
                transitionBuilder: (child, animation) {
                  return FadeTransition(opacity: animation, child: SlideTransition(
                    position: Tween<Offset>(begin: const Offset(0.1, 0), end: Offset.zero).animate(animation),
                    child: child,
                  ));
                },
              ),

              const Spacer(),

              // Next Button
              ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 5,
                ),
                child: Text(
                  _step == 2 ? AppLocalizations.of(context)!.onboardingBtnGo : AppLocalizations.of(context)!.onboardingBtnContinue,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_step) {
      case 0:
        return Column(
          key: const ValueKey(0),
          children: [
            const Icon(LucideIcons.sparkles, size: 80, color: AppColors.primary),
            const SizedBox(height: 32),
            Text(
              AppLocalizations.of(context)!.onboardingStep0,
              style: Theme.of(context).textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.onboardingStep0Sub,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18, height: 1.5, color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        );
      case 1:
        return Column(
          key: const ValueKey(1),
          children: [
            Text(
              AppLocalizations.of(context)!.onboardingStep1,
              style: Theme.of(context).textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _nameController,
              textAlign: TextAlign.center,
              autofocus: true,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodyLarge?.color),
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.onboardingNameHint,
                border: const UnderlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
              onSubmitted: (_) => _next(),
            ),
          ],
        );
      case 2:
        return Column(
          key: const ValueKey(2),
          children: [
            Text(
              AppLocalizations.of(context)!.onboardingStep2,
              style: Theme.of(context).textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                _buildVibeChip(AppLocalizations.of(context)!.onboardingVibeGood),
                _buildVibeChip(AppLocalizations.of(context)!.onboardingVibeStressed),
                _buildVibeChip(AppLocalizations.of(context)!.onboardingVibeOverwhelmed),
                _buildVibeChip(AppLocalizations.of(context)!.onboardingVibeNeutral),
              ],
            ),
          ],
        );
      default:
        return Container();
    }
  }

  Widget _buildVibeChip(String label) {
    final isSelected = _vibe == label;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (val) => setState(() => _vibe = val ? label : ""),
      labelStyle: Theme.of(context).chipTheme.labelStyle?.copyWith(
        color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyMedium?.color,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      selectedColor: AppColors.primary,
      backgroundColor: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}
