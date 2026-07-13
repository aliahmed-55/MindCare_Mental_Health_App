import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/constants/app_text_styles.dart';
import 'package:mindcare_chatbot/widgets/emergency_screens/quick_exercises_strategies.dart';

import 'package:flutter/material.dart';

const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgInput = Color(0xFF1C2333);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _accentGreen = Color(0xFF10B981);
const _accentBlue = Color(0xFF3B82F6);
const _accentOrange = Color(0xFFF97316);
const _accentRed = Color(0xFFF43F5E);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _txtMDark = Color(0xFF4B5A7A);
const _glass = Color(0x22FFFFFF);

// ── Light palette ─────────────────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _bgInputLight = Color(0xFFF0F4FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

// ── Helpers ───────────────────────────────────────────────────
Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bi(bool d) => d ? _bgInput : _bgInputLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;
Color _el(bool d) => d ? const Color(0xFF1A2236) : _bgElLight;

class QuickCopingStrategies extends StatelessWidget {
  final bool isDark;
  const QuickCopingStrategies({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _bd(isDark)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            text: 'coping_strategies'.tr,
            color: _accentGreen,
            isDark: isDark,
          ),
          const SizedBox(height: 14),
          QuickExercisesStrategies(
            title: 'Grounding Exercise',
            subtitle: '5-4-3-2-1 technique to stay present',
            heading1: '🟢 1 thing you can taste',
            heading2: '🟢 2 things you can smell',
            heading3: '🟢 3 things you can hear',
            heading4: '🟢 4 things you can touch',
            heading5: '🟢 5 things you can see',
            isDark: isDark,
          ),
          const SizedBox(height: 10),
          QuickExercisesStrategies(
            title: 'Box Breathing',
            subtitle: 'Calm your nervous system',
            heading1: '🟢 Breathe in for 4 counts',
            heading2: '🟢 Hold for 4 counts',
            heading3: '🟢 Breathe out for 4 counts',
            heading4: '🟢 Hold for 4 counts',
            heading5: '🟢 Repeat 4 times',
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  Reusable contact dialog
// ════════════════════════════════════════════════════════════

class _ContactDialog extends StatelessWidget {
  final String title, confirmLabel;
  final TextEditingController nameCtrl, phoneCtrl, relCtrl;
  final VoidCallback onConfirm;
  final bool isDark;

  const _ContactDialog({
    required this.title,
    required this.nameCtrl,
    required this.phoneCtrl,
    required this.relCtrl,
    required this.confirmLabel,
    required this.onConfirm,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _bc(isDark),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: _bd(isDark)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: _tp(isDark),
              ),
            ),
            const SizedBox(height: 16),
            _DarkField(
              controller: nameCtrl,
              hint: 'name'.tr,
              icon: Icons.person_outline_rounded,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _DarkField(
              controller: phoneCtrl,
              hint: 'phone'.tr,
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _DarkField(
              controller: relCtrl,
              hint: 'relationship'.tr,
              icon: Icons.people_outline_rounded,
              isDark: isDark,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: _bd(isDark)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      'cancel'.tr,
                      style: TextStyle(
                        color: _ts(isDark),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_violet, _teal],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: ElevatedButton(
                      onPressed: onConfirm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        confirmLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DarkField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final bool isDark;

  const _DarkField({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.isDark,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(color: _tp(isDark), fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: _tm(isDark), fontSize: 13),
        prefixIcon: Icon(icon, color: _tm(isDark), size: 18),
        filled: true,
        fillColor: _bi(isDark),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: _bd(isDark)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _violet, width: 1.5),
        ),
      ),
    );
  }
}

// ── Section header with accent bar ───────────────────────────
class _SectionHeader extends StatelessWidget {
  final String text;
  final Color color;
  final bool isDark;
  const _SectionHeader({
    required this.text,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 3,
        height: 20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          color: color,
        ),
      ),
      const SizedBox(width: 10),
      Text(
        text,
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: _tp(isDark),
        ),
      ),
    ],
  );
}
