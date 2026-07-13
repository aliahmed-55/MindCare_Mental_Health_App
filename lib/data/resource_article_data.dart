import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/data/article_content_data.dart';
import 'package:mindcare_chatbot/models/article_content_model.dart';
import 'package:mindcare_chatbot/models/resource_card_model.dart';

class ResourceArticleData {
  static List<ResourceArticleModel> stressResources = [
    ResourceArticleModel(
      id: 'stress_1',
      icon: Icons.self_improvement,
      title: "5-Minute Stress Relief Techniques",
      description:
          "Quick and effective methods to calm your mind when stress hits suddenly.",
      docName: "Dr. Ayesha Khan",
      docIcon: Icons.person,
      time: "5 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "Deep Breathing (4-7-8 Technique)",
          content:
              "Inhale quietly through your nose for 4 seconds. Hold your breath for 7 seconds. Exhale completely through your mouth for 8 seconds. Repeat 3-5 times. This activates your parasympathetic nervous system, reducing stress instantly.",
        ),
        ArticleContentModel(
          heading: "Progressive Muscle Relaxation",
          content:
              "Starting from your toes and moving upward, tense each muscle group for 5 seconds, then release for 10 seconds. Feel the tension leaving your body. This helps distinguish between tension and relaxation.",
        ),
        ArticleContentModel(
          heading: "Mindful Observation",
          content:
              "Choose an object nearby and observe it for 2 minutes as if seeing it for the first time. Notice its color, texture, shape. This grounds you in the present moment, away from stressful thoughts.",
        ),
      ],
    ),
    ResourceArticleModel(
      id: 'stress_2',
      icon: Icons.timer,
      title: "Time Management for Stress Reduction",
      description:
          "Learn how organizing your time can significantly reduce daily stress.",
      docName: "Sarah Ahmed",
      docIcon: Icons.person_outline,
      time: "7 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "The Eisenhower Matrix",
          content:
              "Divide tasks into four quadrants: Urgent & Important, Not Urgent but Important, Urgent but Not Important, and Neither. Focus on quadrant 2 (important but not urgent) to prevent last-minute stress.",
        ),
        ArticleContentModel(
          heading: "Pomodoro Technique",
          content:
              "Work in focused 25-minute intervals followed by 5-minute breaks. After 4 cycles, take a longer 15-30 minute break. This prevents burnout and maintains productivity.",
        ),
        ArticleContentModel(
          heading: "The 2-Minute Rule",
          content:
              "If a task takes less than 2 minutes, do it immediately. This prevents small tasks from piling up and becoming overwhelming stressors.",
        ),
      ],
    ),
    ResourceArticleModel(
      id: 'stress_3',
      icon: Icons.fitness_center,
      title: "Physical Activity to Beat Stress",
      description:
          "How exercise and movement can be your best stress-busting tools.",
      docName: "Dr. Imran Ali",
      docIcon: Icons.person,
      time: "6 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "Endorphins and Stress",
          content:
              "Physical activity releases endorphins – your body's natural mood elevators. Just 20-30 minutes of moderate exercise can significantly reduce stress levels.",
        ),
        ArticleContentModel(
          heading: "Simple Desk Stretches",
          content:
              "Neck rolls: slowly roll your head in circles. Shoulder shrugs: raise shoulders to ears, hold 5 seconds, release. Seated spinal twist: twist gently to each side while seated. These take only 2 minutes.",
        ),
        ArticleContentModel(
          heading: "Walking Meditation",
          content:
              "Take a 10-minute walk focusing on each step. Feel your feet touching the ground, notice your breath, observe surroundings without judgment. Combines exercise with mindfulness.",
        ),
      ],
    ),
  ];
  static List<ResourceArticleModel> anxietyResources = [
    ResourceArticleModel(
      id: 'anxiety_1',
      icon: Icons.psychology,
      title: "Understanding Anxiety",
      description: "Learn what anxiety is, its symptoms, and why it happens.",
      docName: "Dr. Sarah Williams",
      docIcon: Icons.person,
      time: "8 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "What is Anxiety?",
          content:
              "Anxiety is your body's natural response to stress. It's a feeling of fear or apprehension about what's to come. While occasional anxiety is normal, anxiety disorders involve excessive, persistent worry that interferes with daily life.",
        ),
        ArticleContentModel(
          heading: "Common Symptoms",
          content:
              "Physical: rapid heartbeat, sweating, trembling, fatigue. Mental: racing thoughts, difficulty concentrating, irritability. Behavioral: avoiding situations, restlessness, sleep disturbances.",
        ),
        ArticleContentModel(
          heading: "The Fight-or-Flight Response",
          content:
              "Anxiety triggers your sympathetic nervous system, preparing your body to face or flee from perceived threats. Understanding this can help you recognize that physical sensations are just your body's alarm system, not actual danger.",
        ),
      ],
    ),
    ResourceArticleModel(
      id: 'anxiety_2',
      icon: Icons.healing,
      title: "Coping with Depression",
      description:
          "Practical strategies to manage depressive thoughts and improve mood.",
      docName: "Dr. James Carter",
      docIcon: Icons.person,
      time: "10 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "Behavioral Activation",
          content:
              "Depression often makes you want to withdraw. Behavioral activation involves scheduling positive activities – even when you don't feel like it. Start small: a 5-minute walk, calling a friend, or completing one small task. Action often comes before motivation.",
        ),
        ArticleContentModel(
          heading: "Challenging Negative Thoughts",
          content:
              "Keep a thought journal. When you notice a negative thought, write it down. Identify the cognitive distortion (e.g., all-or-nothing thinking, overgeneralization). Then create a more balanced, realistic thought.",
        ),
        ArticleContentModel(
          heading: "Building a Support System",
          content:
              "Isolation worsens depression. Identify 2-3 trusted people you can reach out to. Consider support groups (online or in-person). Sometimes just being around others without talking can help.",
        ),
      ],
    ),
    ResourceArticleModel(
      id: 'anxiety_3',
      icon: Icons.air,
      title: "Grounding Techniques for Panic Attacks",
      description: "Immediate steps to manage panic attacks and acute anxiety.",
      docName: "Dr. Maria Gonzalez",
      docIcon: Icons.person,
      time: "5 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "5-4-3-2-1 Grounding Technique",
          content:
              "Acknowledge 5 things you see around you. Notice 4 things you can touch (feel textures). Recognize 3 things you hear. Identify 2 things you can smell. Acknowledge 1 thing you can taste. This brings you to the present moment.",
        ),
        ArticleContentModel(
          heading: "Deep Breathing During Panic",
          content:
              "During panic, breathing becomes shallow. Practice box breathing: inhale 4 counts, hold 4 counts, exhale 4 counts, hold 4 counts. Repeat until you feel calmer.",
        ),
        ArticleContentModel(
          heading: "Cold Water Technique",
          content:
              "Splash cold water on your face or hold an ice cube. The sudden cold sensation activates your 'dive reflex,' slowing your heart rate and shifting focus from panic to physical sensation.",
        ),
      ],
    ),
  ];

  static List<ResourceArticleModel> selfCareResources = [
    ResourceArticleModel(
      id: 'selfcare_1',
      icon: Icons.self_improvement,
      title: "Daily Self-Care Rituals",
      description:
          "Small, consistent practices that nurture your mind and body.",
      docName: "Emma Watson",
      docIcon: Icons.person_outline,
      time: "6 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "Morning Mindfulness",
          content:
              "Start your day with 5 minutes of silence before checking your phone. Focus on your breath, set an intention for the day. This creates a calm foundation rather than starting with stress.",
        ),
        ArticleContentModel(
          heading: "Digital Boundaries",
          content:
              "Establish tech-free times. No phones during meals. Turn off notifications after 9 PM. Designate one day a week for minimal screen time. Your brain needs rest from constant stimulation.",
        ),
        ArticleContentModel(
          heading: "Evening Wind-Down Routine",
          content:
              "Create a 30-minute pre-sleep ritual: dim lights, gentle stretching, herbal tea, reading (not on screens). This signals your body that it's time to rest, improving sleep quality.",
        ),
      ],
    ),
    ResourceArticleModel(
      id: 'selfcare_2',
      icon: Icons.spa,
      title: "The Art of Saying No",
      description: "How setting boundaries is an essential act of self-care.",
      docName: "Lisa Chen",
      docIcon: Icons.person,
      time: "7 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "Why Saying No Matters",
          content:
              "Every time you say yes to something you don't want to do, you say no to yourself. Protecting your time and energy isn't selfish – it's necessary for mental health.",
        ),
        ArticleContentModel(
          heading: "How to Say No Gracefully",
          content:
              "Be clear but kind. 'I appreciate you thinking of me, but I can't commit to that right now.' No need to over-explain. Remember: 'No' is a complete sentence.",
        ),
        ArticleContentModel(
          heading: "Dealing with Guilt",
          content:
              "It's normal to feel guilty initially. Remind yourself that you're modeling healthy boundaries. People who respect you will respect your boundaries. Those who don't, reveal their own issues.",
        ),
      ],
    ),
    ResourceArticleModel(
      id: 'selfcare_3',
      icon: Icons.night_shelter,
      title: "Sleep Hygiene Guide",
      description:
          "Improve your sleep quality with these evidence-based practices.",
      docName: "Dr. Michael Brown",
      docIcon: Icons.person,
      time: "8 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "Consistent Sleep Schedule",
          content:
              "Go to bed and wake up at the same time every day – even weekends. This regulates your body's internal clock (circadian rhythm), making it easier to fall asleep and wake naturally.",
        ),
        ArticleContentModel(
          heading: "Create an Ideal Sleep Environment",
          content:
              "Keep your bedroom cool (65-68°F / 18-20°C), dark, and quiet. Use blackout curtains, white noise machines if needed. Your brain associates the bedroom with sleep, not work or entertainment.",
        ),
        ArticleContentModel(
          heading: "Pre-Sleep Nutrition",
          content:
              "Avoid caffeine after 2 PM. Limit alcohol – it disrupts REM sleep. Don't eat heavy meals within 3 hours of bedtime. A small snack like banana or warm milk can help due to tryptophan content.",
        ),
      ],
    ),
  ];

  static List<ResourceArticleModel> motivationResources = [
    ResourceArticleModel(
      id: 'motivation_1',
      icon: Icons.emoji_events,
      title: "Finding Your 'Why'",
      description:
          "Discover your deeper purpose to stay motivated through challenges.",
      docName: "Tony Robbins",
      docIcon: Icons.person,
      time: "9 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "Why Purpose Matters",
          content:
              "When you have a strong 'why,' you can endure almost any 'how.' Purpose gives meaning to difficult tasks and helps you persist when motivation dips.",
        ),
        ArticleContentModel(
          heading: "Exercise: Find Your Why",
          content:
              "Write down what matters most to you. Ask yourself: If money weren't an issue, what would I do? What problems do I want to solve? What legacy do I want to leave? Look for patterns.",
        ),
        ArticleContentModel(
          heading: "Connect Daily Actions to Purpose",
          content:
              "Each morning, identify how your tasks connect to your larger purpose. This transforms mundane chores into meaningful steps toward your goals.",
        ),
      ],
    ),
    ResourceArticleModel(
      id: 'motivation_2',
      icon: Icons.trending_up,
      title: "Overcoming Procrastination",
      description: "Practical strategies to start tasks and maintain momentum.",
      docName: "James Clear",
      docIcon: Icons.person,
      time: "7 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "The 2-Minute Rule",
          content:
              "When starting a new habit, make it take less than 2 minutes to do. Want to read? Read one page. Want to exercise? Put on workout clothes. Starting is often the hardest part.",
        ),
        ArticleContentModel(
          heading: "Remove Friction",
          content:
              "Make good habits easy and bad habits hard. Want to floss? Keep floss next to your toothbrush. Want to stop scrolling? Keep phone in another room while working.",
        ),
        ArticleContentModel(
          heading: "Forgive Yourself",
          content:
              "Research shows that people who forgive themselves after procrastinating are less likely to procrastinate again. Guilt leads to more avoidance. Self-compassion leads to action.",
        ),
      ],
    ),
    ResourceArticleModel(
      id: 'motivation_3',
      icon: Icons.favorite,
      title: "Daily Affirmations That Work",
      description: "How to use positive affirmations to rewire your brain.",
      docName: "Louise Hay",
      docIcon: Icons.person_outline,
      time: "5 min read",
      timeIcon: Icons.access_time,
      contents: [
        ArticleContentModel(
          heading: "The Science of Affirmations",
          content:
              "Affirmations activate the brain's reward centers and can rewire neural pathways. They work best when they feel believable – not overly positive statements that trigger resistance.",
        ),
        ArticleContentModel(
          heading: "How to Create Effective Affirmations",
          content:
              "Start with 'I am' or 'I choose.' Make them present tense and positive. Instead of 'I will not be anxious,' try 'I am calm and capable.' Say them with emotion, preferably while looking in a mirror.",
        ),
        ArticleContentModel(
          heading: "Sample Affirmations",
          content:
              "'I am enough exactly as I am.' 'I choose to focus on what I can control.' 'Every day, I'm getting stronger.' 'I deserve rest and peace.' 'My challenges are helping me grow.'",
        ),
      ],
    ),
  ];
}
