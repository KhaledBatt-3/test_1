import 'dart:developer';

class SessionLogService {
  static void logSessionCompleted({
    required String type,
    required Map<String, dynamic> inputs,
    String? suggestedAction,
    bool actionChosen = false,
  }) {
    // In a real app, this would save to Hive/SQLite or backend
    log("✅ SESSION COMPLETED: $type");
    log("Inputs: $inputs");
    log("Action: $suggestedAction (Chosen: $actionChosen)");
  }
}
