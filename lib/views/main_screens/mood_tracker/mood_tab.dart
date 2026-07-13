import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/widgets/mood_tracker_screens/mood_selector.dart';
import 'package:mindcare_chatbot/widgets/mood_tracker_screens/mood_triggers.dart';
import 'package:mindcare_chatbot/widgets/mood_tracker_screens/notes_field.dart';
import 'package:mindcare_chatbot/widgets/mood_tracker_screens/save_button.dart';

// ── Dark palette ──────────────────────────────────────────────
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

// ════════════════════════════════════════════════════════════
//  MoodTab
// ════════════════════════════════════════════════════════════

class MoodTab extends StatelessWidget {
  const MoodTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MoodController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: _bg(isDark),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── AI Detection card ────────────────────────
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _bc(isDark),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isDark ? _violetLight.withOpacity(0.35) : _borderLight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _violet.withOpacity(isDark ? 0.12 : 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: _violet.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.auto_awesome_rounded,
                          color: _violetLight,
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'AI Mood Detection',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: _violetLight,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Write how you feel. AI will detect and save it automatically.',
                    style: TextStyle(fontSize: 12, color: _ts(isDark)),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: controller.aiTextController,
                    maxLines: 3,
                    onChanged: controller.updateAiText,
                    style: TextStyle(color: _tp(isDark), fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Example: I am feeling stressed today',
                      hintStyle: TextStyle(color: _tm(isDark), fontSize: 13),
                      filled: true,
                      fillColor: _bi(isDark),
                      contentPadding: const EdgeInsets.all(14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: isDark ? _borderV : _borderLight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: _violet,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () => SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _violet,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: controller.isDetecting.value
                            ? null
                            : controller.detectMoodFromText,
                        icon: controller.isDetecting.value
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(
                                Icons.search_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                        label: Text(
                          controller.isDetecting.value
                              ? 'detecting'.tr
                              : 'detect_mood'.tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Obx(() {
                    if (controller.detectedEmotion.value.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    final c = controller.getMoodColor(
                      controller.detectedEmotion.value,
                    );
                    return Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: c.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: c.withOpacity(0.35)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.check_circle_rounded,
                              color: _accentGreen,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${'detected'.tr}: '
                              '${controller.detectedEmotion.value}',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: c,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const MoodSelector(),
            const SizedBox(height: 20),
            const MoodTriggers(),
            const SizedBox(height: 20),
            const NotesField(),
            const SizedBox(height: 20),
            const SaveButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
