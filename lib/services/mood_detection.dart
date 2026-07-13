import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class MoodDetectionService {
  static String get _apiKey => dotenv.env['GROQ_API_KEY']!;
  static String get _apiUrl => dotenv.env['GROQ_API_URL']!;
  static Future<Map<String, dynamic>?> detectMood(String text) async {
    if (text.trim().isEmpty) return null;

    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'llama-3.1-8b-instant',
          'temperature': 0.1,
          'max_tokens': 150,
          'messages': [
            {
              'role': 'system',
              'content': '''
You are a mood detection engine for a mental health app.

Analyze the user's text and detect their emotional state.

Return ONLY valid JSON. No explanation.

Rules:
1. "detected_emotion" can be stress, anxiety, sadness, depression, anger, tired, happy, excited, neutral, lonely, fear, overwhelmed, calm, or similar.
2. "mood" must be ONLY one of these app moods:
Very Sad, Sad, Neutral, Happy, Very Happy
3. If user is stressed, anxious, overwhelmed, tired, angry, or depressed, map it to Sad or Very Sad depending on intensity.
4. If user feels normal, map to Neutral.
5. If user feels good, map to Happy.
6. If user feels very excited or excellent, map to Very Happy.
7. confidence must be between 0 and 1.
8. trigger should be one short word like Stress, Anxiety, Sleep, Work, Family, Health, Relationships, or General.

JSON format:
{
  "detected_emotion": "stress",
  "mood": "Sad",
  "confidence": 0.85,
  "trigger": "Stress",
  "note": "User appears stressed based on their message."
}
''',
            },
            {'role': 'user', 'content': text},
          ],
        }),
      );

      debugPrint('Groq Status: ${response.statusCode}');
      debugPrint('Groq Body: ${response.body}');

      if (response.statusCode != 200) return null;

      final decoded = jsonDecode(response.body);
      final content = decoded['choices'][0]['message']['content'];

      final cleanJson = content
          .toString()
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();

      return jsonDecode(cleanJson);
    } catch (e) {
      debugPrint('Mood detection error: $e');
      return null;
    }
  }
}
