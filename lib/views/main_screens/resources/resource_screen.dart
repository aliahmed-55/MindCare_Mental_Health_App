import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/viewmodels/resource_controller.dart';
import 'package:mindcare_chatbot/models/resource_card_model.dart';
import 'package:mindcare_chatbot/views/main_screens/resources/article_screens.dart';
import 'package:mindcare_chatbot/widgets/resources_screens/resource_card.dart';
import 'package:mindcare_chatbot/widgets/resources_screens/resource_search_bar.dart';

// ════════════════════════════════════════════════════════════
//  ResourcesScreen
// ════════════════════════════════════════════════════════════

class ResourcesScreen extends StatelessWidget {
  ResourcesScreen({super.key});

  final ResourcesController controller = Get.put(ResourcesController());

  MoodController get moodController {
    if (Get.isRegistered<MoodController>()) {
      return Get.find<MoodController>();
    }
    return Get.put(MoodController());
  }

  static const _tabs = [
    (Icons.self_improvement_outlined, 'Stress', AppColors.resourceStress),
    (Icons.psychology_alt_outlined, 'Anxiety', AppColors.resourceAnxiety),
    (Icons.favorite_outline, 'Self-Care', AppColors.resourceSelfCare),
    (Icons.emoji_events_outlined, 'Motivation', AppColors.resourceMotivate),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: _buildAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: AppColors.scaffoldGradient),
        child: Column(
          children: [
            ResourcesSearchBar(onChanged: controller.updateSearch),

            Obx(() {
              final info = _getResourceMoodInfo();
              return Padding(
                padding: const EdgeInsets.fromLTRB(14, 8, 14, 6),
                child: _MoodBasedResourceCard(
                  mood: info['mood']!,
                  category: info['category']!,
                  message: info['message']!,
                  color: info['color'] as Color,
                ),
              );
            }),

            Obx(() {
              if (controller.isOnline.value) return const SizedBox.shrink();

              return Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                color: AppColors.accentAmber.withOpacity(0.10),
                child: const Row(
                  children: [
                    Icon(
                      Icons.wifi_off_rounded,
                      size: 13,
                      color: AppColors.accentAmber,
                    ),
                    SizedBox(width: 7),
                    Flexible(
                      child: Text(
                        'Offline — showing local articles',
                        style: TextStyle(
                          fontFamily: AppText.fontBody,
                          fontSize: 12,
                          color: AppColors.accentAmber,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),

            Obx(() {
              final sel = controller.selectedTabIndex.value;

              return Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                child: Row(
                  children: List.generate(_tabs.length, (i) {
                    final (icon, label, color) = _tabs[i];
                    final isSelected = sel == i;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () => controller.changeTab(i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: EdgeInsets.only(
                            right: i < _tabs.length - 1 ? 7 : 0,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? color.withOpacity(0.18)
                                : AppColors.bgCard,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected
                                  ? color.withOpacity(0.55)
                                  : AppColors.borderSubtle,
                              width: isSelected ? 1.5 : 1,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: color.withOpacity(0.22),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                icon,
                                color: isSelected ? color : AppColors.textMuted,
                                size: 20,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                label,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: AppText.fontBody,
                                  fontSize: 11,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                                  color: isSelected
                                      ? color
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              );
            }),

            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.teal,
                      strokeWidth: 2,
                    ),
                  );
                }

                final articles = controller.filteredArticles;

                if (articles.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppColors.violet.withOpacity(0.10),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.search_off_rounded,
                            color: AppColors.textMuted,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text('No resources found', style: AppText.h3),
                        const SizedBox(height: 6),
                        const Text(
                          'Try a different category or keyword',
                          style: AppText.body,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
                  itemCount: articles.length,
                  itemBuilder: (ctx, i) {
                    final article = articles[i];

                    return ResourceCard(
                      article: article,
                      onTap: () =>
                          Get.to(() => ArticleScreen(article: article)),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getResourceMoodInfo() {
    if (moodController.moodHistory.isEmpty) {
      return {
        'mood': 'No mood detected yet',
        'category': 'Self-Care',
        'message':
            'Track your mood first, then MindCare will recommend suitable mental health resources.',
        'color': AppColors.violet,
      };
    }

    final history = moodController.moodHistory.toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    final latest = history.first;
    final mood = latest.mood;
    final triggers = latest.triggers.join(' ').toLowerCase();

    String category = 'Self-Care';
    String message =
        'MindCare selected self-care resources based on your latest mood.';
    Color color = AppColors.resourceSelfCare;

    if (triggers.contains('stress')) {
      category = 'Stress';
      message =
          'MindCare selected stress management resources because stress was detected.';
      color = AppColors.resourceStress;
    } else if (triggers.contains('anxiety') || triggers.contains('anxious')) {
      category = 'Anxiety';
      message =
          'MindCare selected anxiety support resources based on your latest mood.';
      color = AppColors.resourceAnxiety;
    } else if (mood == 'Very Sad' || mood == 'Sad') {
      category = 'Self-Care';
      message =
          'MindCare selected self-care resources because your latest mood is low.';
      color = AppColors.resourceSelfCare;
    } else if (mood == 'Neutral') {
      category = 'Self-Care';
      message =
          'MindCare selected self-care resources to help you stay balanced.';
      color = AppColors.resourceSelfCare;
    } else if (mood == 'Happy' || mood == 'Very Happy') {
      category = 'Motivation';
      message =
          'MindCare selected motivational resources to support your positive mood.';
      color = AppColors.resourceMotivate;
    }

    return {
      'mood': mood,
      'category': category,
      'message': message,
      'color': color,
    };
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.bgCard,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textSecondary,
            size: 16,
          ),
        ),
      ),
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              gradient: const LinearGradient(
                colors: [AppColors.violet, AppColors.accentBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Image.asset(
                'assets/images/book.png',
                height: 22,
                width: 22,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Resources', style: AppText.appBarTitle),
                SizedBox(height: 1),
                Text(
                  'Helpful content for your wellbeing',
                  style: AppText.caption,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MoodBasedResourceCard extends StatelessWidget {
  final String mood;
  final String category;
  final String message;
  final Color color;

  const _MoodBasedResourceCard({
    required this.mood,
    required this.category,
    required this.message,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.35)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.14),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(0.14),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.35)),
            ),
            child: Icon(Icons.auto_awesome_rounded, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Mood Based Resources',
                  style: TextStyle(
                    fontFamily: AppText.fontBody,
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Latest mood: $mood  •  Suggested: $category',
                  style: TextStyle(
                    fontFamily: AppText.fontBody,
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  message,
                  style: const TextStyle(
                    fontFamily: AppText.fontBody,
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


