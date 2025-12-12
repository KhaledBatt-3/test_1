
import 'package:google_generative_ai/google_generative_ai.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

class AIService {
  // Access key from environment variables
  static String? get _apiKey => dotenv.env['GEMINI_API_KEY'];
  
  late final GenerativeModel _model;
  bool _isInitialized = false;

  AIService() {
    final key = _apiKey;
    if (key != null && key.isNotEmpty && key != "YOUR_API_KEY_HERE") {
       _model = GenerativeModel(model: 'gemini-pro', apiKey: key);
       _isInitialized = true;
    }
  }
  
  // Singleton pattern or Provider? 
  // For now, simple class. Provider is better.

  Future<String?> generateAdvice({
    required String flowType,
    required Map<String, dynamic> data,
    required String languageCode, // 'en' or 'ar'
  }) async {
    if (!_isInitialized) {
      final key = _apiKey;
      if (key == null || key.isEmpty || key == "YOUR_API_KEY_HERE") {
        print("AIService: Missing API Key in .env");
        return null; 
      }
      _model = GenerativeModel(model: 'gemini-pro', apiKey: key);
      _isInitialized = true;
    }

    try {
      final prompt = _buildPrompt(flowType, data, languageCode);
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      return response.text;
    } catch (e) {
      print("AI Generation Error: $e");
      return null;
    }
  }

  String _buildPrompt(String flowType, Map<String, dynamic> data, String lang) {
    final isAr = lang == 'ar';
    final base = isAr 
       ? "أنت مساعد ذكي للصحة النفسية. المستخدم يمر بموقف ويريد نصيحة عملية صغيرة جداً (جملة واحدة)." 
       : "You are a mental health companion. The user is in a specific flow and needs one small, actionable suggestion (1 sentence max).";
    
    String contextData = "";
    data.forEach((k, v) => contextData += "$k: $v\n");

    return """
$base

Flow: $flowType
User Data:
$contextData

Provide a purely supportive and actionable step they can take right now. No fluff.
""";
  }
}
