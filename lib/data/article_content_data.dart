import '../models/article_content_model.dart';

class ArticleContentData {
  static List<ArticleContentModel> stressContent = [
    ArticleContentModel(
      heading: "What is Stress?",
      content:
          "Stress is your body's reaction to pressure. "
          "It can come from work, studies, or personal life.",
    ),
    ArticleContentModel(
      heading: "Simple Breathing Exercise",
      content:
          "Take a deep breath for 4 seconds, "
          "hold for 4 seconds, and exhale for 6 seconds.",
    ),
    ArticleContentModel(
      heading: "Identifying Stress Triggers",
      content:
          "Common stress triggers include work deadlines, relationship conflicts, financial concerns, and major life changes. By keeping a stress journal, you can begin to identify patterns and specific situations that cause you the most difficulty. ",
      //  "hold for 4 seconds, and exhale for 6 seconds.",
    ),
    ArticleContentModel(
      heading: "Healthy Coping Strategies",
      content:
          ". **Deep Breathing**: Practice the 4-7-8 breathing technique - inhale for 4 counts, hold for 7, exhale for 8."
          "2. **Progressive Muscle Relaxation**: Systematically tense and release different muscle groups to reduce physical tension. "
          "3. **Time Management**: Break large tasks into smaller, manageable steps and prioritize based on importance."
          "4. **Social Support**: Reach out to trusted friends, family members, or mental health professionals when feeling overwhelmed.",
    ),
    ArticleContentModel(
      heading: "Daily Tips",
      content:
          "Try to take short breaks, drink water, "
          "and avoid overthinking.",
    ),
  ];

  static List<ArticleContentModel> anxietyContent = [
    ArticleContentModel(
      heading: "Understanding Anxiety",
      content:
          "Anxiety is a feeling of fear or worry "
          "about future events.",
    ),
    ArticleContentModel(
      heading: "How to Calm Anxiety",
      content:
          "Focus on your senses and remind yourself "
          "that you are safe.",
    ),
  ];
}
