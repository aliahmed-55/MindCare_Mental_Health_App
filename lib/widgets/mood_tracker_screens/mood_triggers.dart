import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';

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

class MoodTriggers extends StatelessWidget {
  const MoodTriggers({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MoodController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    const triggers = [
      'Stress',
      'Work',
      'Family',
      'Sleep',
      'Health',
      'Weather',
      'Social Media',
      'Relationships',
      'Music',
    ];

    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final fontSz = w < 600 ? 12.0 : 13.0;
        final spacing = w < 600 ? 8.0 : 10.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionLabel(text: 'affecting_mood'.tr, isDark: isDark),
            const SizedBox(height: 12),
            Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: triggers
                  .map(
                    (t) => Obx(() {
                      final sel = controller.selectedTriggers.contains(t);
                      return GestureDetector(
                        onTap: () => controller.toggleTrigger(t),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: EdgeInsets.symmetric(
                            horizontal: w < 600 ? 12 : 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: sel ? _teal.withOpacity(0.15) : _bc(isDark),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: sel
                                  ? _teal.withOpacity(0.60)
                                  : _bd(isDark),
                              width: sel ? 1.5 : 1,
                            ),
                          ),
                          child: Text(
                            t,
                            style: TextStyle(
                              fontSize: fontSz,
                              fontWeight: FontWeight.w500,
                              color: sel ? _teal : _ts(isDark),
                            ),
                          ),
                        ),
                      );
                    }),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

// ── Section label ─────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  final bool isDark;
  const _SectionLabel({required this.text, required this.isDark});

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      color: _tp(isDark),
    ),
  );
}
