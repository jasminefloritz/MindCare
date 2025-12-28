import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static Future<String> analyzeEmotion(String noteContent) async {
    try {
      final apiKey = dotenv.env['GEMINI_API_KEY'];

      if (apiKey == null || apiKey.isEmpty) {
        return "⚠️ Gemini API key not found. Please check your .env file.";
      }

      final model = GenerativeModel(
        model: 'models/gemini-2.5-flash',
        apiKey: apiKey,
      );

      final prompt = """
You are a supportive journaling assistant.

Analyze the emotional tone of the journal entry below.

Respond in this format ONLY:
The suggestions should not be in questions format. 

Emotion:
(one or two words)

Suggestions:
- suggestion 1
- suggestion 2
- suggestion 3

Rules:
- No medical or clinical advice
- Be kind, calm, and supportive

Journal entry:
"$noteContent"
""";

      final response =
          await model.generateContent([Content.text(prompt)]);

      return response.text ??
          "I couldn't analyze this entry right now. Please try again.";
    } catch (e) {
      return "⚠️ Something went wrong while analyzing the note.\n\nError: $e";
    }
  }
}
