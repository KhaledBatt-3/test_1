
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/ai_service.dart';

// Simple provider
final aiServiceProvider = Provider<AIService>((ref) {
  return AIService();
});


