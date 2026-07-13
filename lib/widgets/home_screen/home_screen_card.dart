import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/viewmodels/streak_controller.dart';
import 'package:mindcare_chatbot/viewmodels/wellness_controller.dart';

// ════════════════════════════════════════════════════════════
//  CustomCard  – dark card with gradient icon + arrow button
// ════════════════════════════════════════════════════════════

class CustomCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final Color bgcolor; // used as icon-bg gradient start
  final Color cardcolor; // (kept for API compat; we use AppColors.bgCard)
  final String buttonText;
  final Color buttonColor; // accent colour for button border + label
  final VoidCallback onCardTap;
  final VoidCallback onButtonTap;

  const CustomCard({
    super.key,
    required this.cardcolor,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.bgcolor,
    required this.buttonText,
    required this.buttonColor,
    required this.onCardTap,
    required this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    // WellnessController may be needed by callers – keep the find()
    Get.find<WellnessController>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final h = constraints.maxHeight;
        final iconSize = h * 0.20;
        final titleSize = h * 0.082;
        final subtitleSize = h * 0.072;

        return GestureDetector(
          onTap: onCardTap,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.borderSubtle),
              boxShadow: [
                BoxShadow(
                  color: buttonColor.withOpacity(0.10),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Icon badge ────────────────────────────────
                  Container(
                    width: iconSize + 16,
                    height: iconSize + 16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: LinearGradient(
                        colors: [bgcolor, buttonColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: buttonColor.withOpacity(0.38),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        imagePath,
                        height: iconSize,
                        width: iconSize,
                        color: Colors.white,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  SizedBox(height: h * 0.04),

                  // ── Title ─────────────────────────────────────
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppText.fontHeading,
                      fontSize: titleSize.clamp(12.0, 16.0),
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  SizedBox(height: h * 0.012),

                  // ── Subtitle ──────────────────────────────────
                  Flexible(
                    child: Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppText.fontBody,
                        fontSize: subtitleSize.clamp(9.0, 12.0),
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ),

                  SizedBox(height: h * 0.035),

                  // ── Open button ───────────────────────────────
                  GestureDetector(
                    onTap: onButtonTap,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: buttonColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: buttonColor.withOpacity(0.35),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            buttonText,
                            style: TextStyle(
                              fontFamily: AppText.fontBody,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: buttonColor,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: buttonColor,
                            size: 13,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class ProgressCard extends StatelessWidget {
  final double width;
  final double height; // kept in signature for API compatibility
  const ProgressCard({super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    // ✅ Controllers — exactly as original, no changes
    final WellnessController wellnessController = Get.find();
    final MoodController moodController = Get.find();
    final StreakController streakController = Get.find();

    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0x387C3AED), Color(0x1A00E5CC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Header row ──────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Today's Progress", style: AppText.h3),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.teal.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.teal.withOpacity(0.35)),
                  ),
                  child: Text(
                    _todayLabel(),
                    style: const TextStyle(
                      fontFamily: AppText.fontBody,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.teal,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ── Three stat boxes ─────────────────────────────
            Row(
              children: [
                // 1. Mood Checks — MoodController se
                Expanded(
                  child: Obx(
                    () => _StatBox(
                      value: moodController.todayMoodCount.toString(),
                      label: 'Mood\nChecks',
                      valueColor: AppColors.teal,
                      bgColor: AppColors.teal.withOpacity(0.10),
                      borderColor: AppColors.teal.withOpacity(0.25),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // 2. Mins Meditation — WellnessController.totalMinutes se
                Expanded(
                  child: Obx(
                    () => _StatBox(
                      value: wellnessController.totalMinutes.value.toString(),
                      label: 'Mins\nMeditation',
                      valueColor: AppColors.accentAmber,
                      bgColor: AppColors.accentAmber.withOpacity(0.10),
                      borderColor: AppColors.accentAmber.withOpacity(0.25),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // 3. Day Streak — StreakController se
                Expanded(
                  child: Obx(
                    () => _StatBox(
                      value: streakController.currentStreak.value.toString(),
                      label: 'Day\nStreak 🔥',
                      valueColor: AppColors.accentEmergency,
                      bgColor: AppColors.accentEmergency.withOpacity(0.10),
                      borderColor: AppColors.accentEmergency.withOpacity(0.25),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ── Daily Goal row (static UI — connect later) ────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Daily Goal', style: AppText.caption),
                // ── Percentage label: static "0%" for now ─────
                // TODO: replace with Obx + controller value when ready
                const Text(
                  '0%',
                  style: TextStyle(
                    fontFamily: AppText.fontBody,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.teal,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 7),

            // ── Progress bar track ────────────────────────────
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Stack(
                children: [
                  // Track
                  Container(height: 5, color: Colors.white.withOpacity(0.08)),
                  // Fill — static width 0% for now
                  // TODO: wrap with Obx + FractionallySizedBox when ready
                  FractionallySizedBox(
                    widthFactor: 0.0, // replace with computed value later
                    child: Container(
                      height: 5,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColors.violet, AppColors.teal],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _todayLabel() {
    final now = DateTime.now();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[now.month - 1]} ${now.day}';
  }
}

// ── Reusable stat box ─────────────────────────────────────────
class _StatBox extends StatelessWidget {
  final String value;
  final String label;
  final Color valueColor;
  final Color bgColor;
  final Color borderColor;

  const _StatBox({
    required this.value,
    required this.label,
    required this.valueColor,
    required this.bgColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontFamily: AppText.fontHeading,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: valueColor,
              height: 1.0,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppText.caption,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
