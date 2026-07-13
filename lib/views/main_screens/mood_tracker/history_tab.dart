import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/translations/app_translations.dart';
import 'package:mindcare_chatbot/widgets/mood_tracker_screens/history_item.dart';
import 'package:get/get.dart';

const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgInput = Color(0xFF1C2333);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _violetLight = Color(0xFFA855F7);
const _accentPink = Color(0xFFEC4899);
const _accentRed = Color(0xFFF43F5E);
const _accentGreen = Color(0xFF10B981);
const _accentAmber = Color(0xFFFFB547);
const _moodVerySad = Color(0xFFEF4444);
const _moodSad = Color(0xFFF97316);
const _moodNeutral = Color(0xFFEAB308);
const _moodHappy = Color(0xFF22C55E);
const _moodVHappy = Color(0xFF7C3AED);
const _graphLine = Color(0xFF7C3AED);
const _graphAvg = Color(0xFF22C55E);
const _graphHigh = Color(0xFFF97316);
const _bgSurface = Color(0xFF162032);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _txtMDark = Color(0xFF4B5A7A);
const _glass = Color(0x22FFFFFF);
const _borderV = Color(0x597C3AED);

// ── Light palette ─────────────────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgInputLight = Color(0xFFF0F4FF);
const _bgElLight = Color(0xFFEEF2FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

// ── Theme helper ──────────────────────────────────────────────
Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bi(bool d) => d ? _bgInput : _bgInputLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;

class HistoryTab extends StatelessWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MoodController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: _bg(isDark),
      child: Obx(() {
        if (controller.moodHistory.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: _accentPink.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.sentiment_neutral_rounded,
                    color: _accentPink,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'no_history'.tr,
                  style: TextStyle(
                    color: _tp(isDark),
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'start_tracking'.tr,
                  style: TextStyle(color: _ts(isDark), fontSize: 14),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.moodHistory.length,
          itemBuilder: (context, index) {
            final mood = controller.moodHistory[index];
            return HistoryItem(
              image: controller.getMoodImage(mood.mood),
              mood: mood.mood,
              triggers: mood.triggers.join(', '),
              date: '${mood.date.day}/${mood.date.month}/${mood.date.year}',
              moodColor: controller.getMoodColor(mood.mood),
              onDelete: () => controller.confirmDelete(index),
            );
          },
        );
      }),
    );
  }
}
