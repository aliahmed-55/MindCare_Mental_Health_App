import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/viewmodels/wellness_controller.dart';
import 'package:mindcare_chatbot/models/progress_item.dart';
import 'package:mindcare_chatbot/views/main_screens/wellness_activities_screens/video_player_screen.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/activity_tile.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/exercise_card.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/progress_card.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/recommendation_card.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/video_card.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/wellness_tabs.dart';

// ── Dark palette ──────────────────────────────────────────────
const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgSurface = Color(0xFF162032);
const _bgInput = Color(0xFF1C2333);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _violetLight = Color(0xFFA855F7);
const _accentGreen = Color(0xFF10B981);
const _accentBlue = Color(0xFF3B82F6);
const _accentAmber = Color(0xFFFFB547);
const _accentRed = Color(0xFFF43F5E);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _txtMDark = Color(0xFF4B5A7A);
const _glass = Color(0x22FFFFFF);

// ── Light palette ─────────────────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

// ── Helpers ───────────────────────────────────────────────────
Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;
Color _el(bool d) => d ? _bgInput : _bgElLight;

// ════════════════════════════════════════════════════════════
//  WellnessMainScreen
// ════════════════════════════════════════════════════════════

class WellnessMainScreen extends StatefulWidget {
  const WellnessMainScreen({super.key});

  @override
  State<WellnessMainScreen> createState() => _WellnessMainScreenState();
}

class _WellnessMainScreenState extends State<WellnessMainScreen> {
  final controller = Get.put(WellnessController());

  MoodController get moodController {
    if (Get.isRegistered<MoodController>()) {
      return Get.find<MoodController>();
    }
    return Get.put(MoodController());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _bg(isDark),
      appBar: _buildAppBar(context, isDark),
      body: Container(
        color: _bg(isDark),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => WellnessTabs(
                    selectedIndex: controller.selectedTabIndex.value,
                    onTabSelected: controller.changeTab,
                    tabs: controller.tabs,
                  ),
                ),

                const SizedBox(height: 12),

                Obx(() {
                  final info = _getWellnessMoodInfo();
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: _MoodBasedRecommendationCard(
                      isDark: isDark,
                      title: info['title']!,
                      mood: info['mood']!,
                      message: info['message']!,
                      category: info['category']!,
                      icon: Icons.auto_awesome_rounded,
                      color: info['color'] as Color,
                    ),
                  );
                }),

                const SizedBox(height: 20),

                Obx(() {
                  final activity = controller.recommendedActivity.value;
                  if (activity == null) return const SizedBox.shrink();

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: RecommendationCard(
                      title: activity.title,
                      description: activity.description,
                      imagePath: activity.imagePath,
                      onTap: () =>
                          Get.to(() => ExerciseDetailScreen(data: activity)),
                    ),
                  );
                }),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 14, bottom: 8),
                  child: _SectionLabel(
                    text: 'all_activities'.tr,
                    isDark: isDark,
                  ),
                ),

                Obx(() {
                  if (controller.isLoadingFromFirestore.value) {
                    return const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: _teal,
                          strokeWidth: 2,
                        ),
                      ),
                    );
                  }

                  if (controller.filteredList.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Text(
                          'no_activities'.tr,
                          style: TextStyle(color: _ts(isDark)),
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: controller.filteredList
                        .map(
                          (a) => ActivityTile(
                            activity: a,
                            onTap: () =>
                                Get.to(() => ExerciseDetailScreen(data: a)),
                          ),
                        )
                        .toList(),
                  );
                }),

                const SizedBox(height: 4),

                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 14, bottom: 10),
                  child: _SectionLabel(
                    text: 'mindcare_videos'.tr,
                    isDark: isDark,
                  ),
                ),

                Obx(() {
                  if (controller.isVideoLoading.value) {
                    return const SizedBox(
                      height: 200,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: _teal,
                          strokeWidth: 2,
                        ),
                      ),
                    );
                  }

                  if (controller.videoError.isNotEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: Center(
                        child: Text(
                          controller.videoError.value,
                          style: TextStyle(color: _ts(isDark)),
                        ),
                      ),
                    );
                  }

                  if (controller.videoList.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  return SizedBox(
                    height: 210,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      itemCount: controller.videoList.length,
                      itemBuilder: (ctx, i) {
                        final video = controller.videoList[i];
                        return VideoCard(
                          video: video,
                          onTap: () =>
                              Get.to(() => VideoPlayerScreen(video: video)),
                        );
                      },
                    ),
                  );
                }),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Obx(
                    () => WellnessProgressCard(
                      title: 'todays_progress'.tr,
                      items: [
                        ProgressItemData(
                          value: controller.completedActivities.value
                              .toString(),
                          label: 'Activities\nCompleted',
                          color: _accentGreen,
                        ),
                        ProgressItemData(
                          value: '${controller.totalMinutes.value} min',
                          label: 'Time\nSpent',
                          color: _accentBlue,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Map<String, dynamic> _getWellnessMoodInfo() {
    if (moodController.moodHistory.isEmpty) {
      return {
        'title': 'Mood Based Recommendation',
        'mood': 'No mood detected yet',
        'category': 'All',
        'message':
            'Track your mood first, then MindCare will suggest the most suitable wellness activities for you.',
        'color': _violet,
      };
    }

    final history = moodController.moodHistory.toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    final latest = history.first;
    final mood = latest.mood;
    final triggers = latest.triggers.join(' ').toLowerCase();

    String category = 'All';
    String message =
        'MindCare selected general wellness activities based on your latest mood.';
    Color color = _teal;

    if (triggers.contains('stress')) {
      category = 'Stress';
      message =
          'MindCare suggests stress relief activities because your latest mood shows stress.';
      color = _accentRed;
    } else if (triggers.contains('anxiety') || triggers.contains('anxious')) {
      category = 'Anxiety';
      message =
          'MindCare suggests anxiety relief and calming activities for your latest mood.';
      color = _accentAmber;
    } else if (triggers.contains('sleep') || triggers.contains('tired')) {
      category = 'Sleep';
      message =
          'MindCare suggests sleep and relaxation activities because tiredness was detected.';
      color = _accentBlue;
    } else if (mood == 'Very Sad') {
      category = 'Depression';
      message =
          'MindCare suggests gentle depression support activities because your latest mood is very low.';
      color = _accentRed;
    } else if (mood == 'Sad') {
      category = 'Relaxation';
      message =
          'MindCare suggests relaxation activities because your latest mood is sad.';
      color = _accentAmber;
    } else if (mood == 'Neutral') {
      category = 'Meditation';
      message =
          'MindCare suggests meditation activities to help you maintain emotional balance.';
      color = _teal;
    } else if (mood == 'Happy' || mood == 'Very Happy') {
      category = 'All';
      message =
          'MindCare suggests positive wellness activities to help you maintain this good mood.';
      color = _accentGreen;
    }

    return {
      'title': 'Mood Based Recommendation',
      'mood': mood,
      'category': category,
      'message': message,
      'color': color,
    };
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDark) {
    final bg = _bc(isDark);
    final txtP = _tp(isDark);
    final txtS = _ts(isDark);
    final bdr = _bd(isDark);

    return AppBar(
      backgroundColor: bg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.06) : _bgElLight,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: bdr),
          ),
          child: Icon(Icons.arrow_back_ios_new_rounded, color: txtS, size: 16),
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
                colors: [_accentGreen, _teal],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Image.asset(
                'assets/images/heartbeat.png',
                height: 22,
                width: 22,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'wellness_activities'.tr,
                  style: TextStyle(
                    color: txtP,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  'wellness_subtitle'.tr,
                  style: TextStyle(color: txtS, fontSize: 11),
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

class _MoodBasedRecommendationCard extends StatelessWidget {
  final bool isDark;
  final String title;
  final String mood;
  final String category;
  final String message;
  final IconData icon;
  final Color color;

  const _MoodBasedRecommendationCard({
    required this.isDark,
    required this.title,
    required this.mood,
    required this.category,
    required this.message,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.35)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(isDark ? 0.14 : 0.08),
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
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: _tp(isDark),
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Latest mood: $mood  •  Suggested: $category',
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  message,
                  style: TextStyle(
                    color: _ts(isDark),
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

class _SectionLabel extends StatelessWidget {
  final String text;
  final bool isDark;
  const _SectionLabel({required this.text, required this.isDark});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 3,
        height: 18,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          gradient: const LinearGradient(
            colors: [_violet, _teal],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
      const SizedBox(width: 10),
      Text(
        text,
        style: TextStyle(
          color: _tp(isDark),
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}
