import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';

class SessionEntry {
  final DateTime timestamp;
  final String type; // "decision", "looping", "worst_case", "overwhelmed"
  final Map<String, dynamic> inputs;
  final String? suggestedAction;

  SessionEntry({
    required this.timestamp,
    required this.type,
    required this.inputs,
    this.suggestedAction,
  });

  Map<String, dynamic> toJson() => {
    'timestamp': timestamp.toIso8601String(),
    'type': type,
    'inputs': inputs,
    'suggestedAction': suggestedAction,
  };

  factory SessionEntry.fromJson(Map<String, dynamic> json) {
    return SessionEntry(
      timestamp: DateTime.parse(json['timestamp']),
      type: json['type'],
      inputs: Map<String, dynamic>.from(json['inputs'] ?? {}),
      suggestedAction: json['suggestedAction'],
    );
  }

  String get prettyType {
    switch (type) {
      case 'decision': return 'Decision Flow';
      case 'looping': return 'Loop Breaker';
      case 'worst_case': return 'Worst Case';
      case 'overwhelmed': return 'Overwhelm Flow';
      case 'sos': return 'SOS Breathing';
      case 'quick_log': return 'Quick Log';
      case 'vent': return 'Voice Journal';
      default: return type;
    }
  }
}

class SessionNotifier extends Notifier<List<SessionEntry>> {
  @override
  List<SessionEntry> build() {
    // Load from storage initially
    return StorageService().loadSessions();
  }

  void addEntry(SessionEntry entry) {
    state = [...state, entry];
    StorageService().saveSessions(state);
  }

  void clearAll() {
    state = [];
    StorageService().saveSessions(state);
  }
}

final sessionProvider = NotifierProvider<SessionNotifier, List<SessionEntry>>(() {
  return SessionNotifier();
});

/// Calculates "Mind Points" based on completed sessions.
/// 50 points per session. 
/// - Level 1: 0 - 200 (Blue)
/// - Level 2: 200 - 500 (Purple)
/// - Level 3: 500+ (Gold)
final mindPointsProvider = Provider<int>((ref) {
  final sessions = ref.watch(sessionProvider);
  return sessions.length * 50;
});
