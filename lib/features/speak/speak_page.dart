import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/providers/session_provider.dart';
import '../../l10n/app_localizations.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/premium_background.dart';

class SpeakPage extends ConsumerStatefulWidget {
  const SpeakPage({super.key});

  @override
  ConsumerState<SpeakPage> createState() => _SpeakPageState();
}

class _SpeakPageState extends ConsumerState<SpeakPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late stt.SpeechToText _speech;
  bool _isListening = false;
  bool _speechAvailable = false;
  String _transcript = '';
  
  // Selected prompt topic
  String _selectedTopic = "Vent";
  final List<String> _topicKeys = ["Vent", "Gratitude", "Idea", "Dream", "Worry", "Reflection"];

  String _getTopicLabel(String key, AppLocalizations l10n) {
    switch (key) {
      case "Vent": return l10n.topicVent;
      case "Gratitude": return l10n.topicGratitude;
      case "Idea": return l10n.topicIdea;
      case "Dream": return l10n.topicDream;
      case "Worry": return l10n.topicWorry;
      case "Reflection": return l10n.topicReflection;
      default: return key;
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _speech = stt.SpeechToText();
    _initializeSpeech();
  }

  Future<void> _initializeSpeech() async {
    _speechAvailable = await _speech.initialize(
      onError: (error) => print('Speech error: $error'),
      onStatus: (status) {
        print('Speech status: $status');
        if (status == 'done' || status == 'notListening') {
          if (mounted) setState(() => _isListening = false);
        }
      },
      debugLogging: true,
    );
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    _speech.stop();
    super.dispose();
  }

  Future<void> _toggleListening() async {
    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
    } else {
      // Request permission
      final status = await Permission.microphone.request();
      if (!status.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Microphone permission denied')),
        );
        return;
      }

      if (!_speechAvailable) {
        // Try initializing again if it failed briefly
        await _initializeSpeech();
        if (!_speechAvailable) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Speech recognition not available. Please check permissions.'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      }

      setState(() => _isListening = true);
      
      try {
        await _speech.listen(
          onResult: (result) {
            setState(() {
              _transcript = result.recognizedWords;
            });
          },
          listenFor: const Duration(minutes: 30), 
          pauseFor: const Duration(seconds: 120), 
          partialResults: true,
          cancelOnError: false, 
          listenMode: stt.ListenMode.dictation, 
        );
      } catch (e) {
        setState(() => _isListening = false);
        print("Listen error: $e");
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  void _saveToTimeline() {
    if (_transcript.isEmpty) return;
    
    final l10n = AppLocalizations.of(context)!;
    ref.read(sessionProvider.notifier).addEntry(SessionEntry(
      type: 'voice_journal', 
      timestamp: DateTime.now(),
      suggestedAction: '${l10n.voiceJournal}: $_selectedTopic', 
      inputs: {
        'transcript': _transcript,
        'topic': _selectedTopic,
      },
    ));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved to your Daily Timeline! 📝')), 
    );
    
    setState(() => _transcript = '');
  }

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _transcript));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied to clipboard')),
    );
  }

  void _clearText() {
    setState(() => _transcript = '');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PremiumBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          const CustomAppBar(),
          
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 120), // Increased bottom padding for nav bar overlap
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header & Prompts
                Text(
                  l10n.voiceJournal,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.speakSubheading,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: 32),
                
                // Prompts Carousel
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _topicKeys.map((topicKey) {
                      final isSelected = _selectedTopic == topicKey;
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: FilterChip(
                          label: Text(_getTopicLabel(topicKey, l10n)),
                          selected: isSelected,
                          onSelected: (val) => setState(() => _selectedTopic = topicKey),
                          backgroundColor: Theme.of(context).cardColor,
                          selectedColor: AppColors.primary.withValues(alpha: 0.2),
                          checkmarkColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? AppColors.primary : null,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected ? AppColors.primary : Colors.transparent,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                
                const SizedBox(height: 20), // Reduced spacer

                // Visualizer & Mic
                Center(
                  child: SizedBox(
                    width: 200, // Reduced from 260
                    height: 200,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Pulse Animation
                        if (_isListening)
                          AnimatedBuilder(
                            animation: _controller,
                            builder: (context, child) {
                              return Container(
                                width: 160 + (_controller.value * 40),
                                height: 160 + (_controller.value * 40),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primary.withValues(alpha: 0.1 - (_controller.value * 0.1)),
                                ),
                              );
                            },
                          ),
                        if (_isListening)
                          AnimatedBuilder(
                            animation: _controller,
                            builder: (context, child) {
                              return Container(
                                width: 140 + (_controller.value * 30),
                                height: 140 + (_controller.value * 30),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primary.withValues(alpha: 0.2 - (_controller.value * 0.1)),
                                ),
                              );
                            },
                          ),
                        
                        // Main Mic Button
                        GestureDetector(
                          onTap: _toggleListening,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: 100, // Reduced from 120
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: _isListening 
                                    ? [AppColors.primary, AppColors.primaryVariant]
                                    : [Theme.of(context).cardColor, Theme.of(context).cardColor],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _isListening 
                                      ? AppColors.primary.withValues(alpha: 0.4) 
                                      : Colors.black.withValues(alpha: 0.1),
                                  blurRadius: _isListening ? 30 : 20,
                                  offset: const Offset(0, 10),
                                )
                              ],
                            ),
                            child: Icon(
                              _isListening ? LucideIcons.mic : LucideIcons.mic,
                              size: 40,
                              color: _isListening ? Colors.white : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    _isListening ? l10n.listening : l10n.tapToSpeak,
                    style: TextStyle(
                      color: _isListening ? AppColors.primary : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 16), // Fixed spacing instead of Spacer
                
                // Controls Row
                if (_transcript.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(LucideIcons.copy, size: 20),
                          onPressed: _copyToClipboard,
                          tooltip: "Copy text",
                        ),
                        IconButton(
                          icon: const Icon(LucideIcons.trash2, size: 20, color: Colors.redAccent),
                          onPressed: _clearText,
                          tooltip: "Clear text",
                        ),
                      ],
                    ),
                  ),

                // Transcript Box
                SizedBox(
                  height: 180, // Reduced height as requested ("make box smaller")
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      reverse: true, // Always show latest text
                      child: Text(
                        _transcript.isEmpty ? l10n.saySomething : _transcript,
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.5,
                          color: _transcript.isEmpty 
                            ? Theme.of(context).disabledColor 
                            : Theme.of(context).textTheme.bodyLarge?.color,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Save Button
                if (_transcript.isNotEmpty)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _saveToTimeline,
                      icon: const Icon(LucideIcons.save),
                      label: Text(l10n.saveEntry),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 4,
                      ),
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
