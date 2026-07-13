import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';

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

class QuickExercisesStrategies extends StatelessWidget {
  final String title, subtitle;
  final String heading1, heading2, heading3, heading4, heading5;
  final bool isDark;

  const QuickExercisesStrategies({
    super.key,
    required this.title,
    required this.subtitle,
    required this.heading1,
    required this.heading2,
    required this.heading3,
    required this.heading4,
    required this.heading5,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _accentGreen.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _accentGreen.withOpacity(0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: _accentGreen.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.spa_outlined,
                  color: _accentGreen,
                  size: 16,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _accentGreen,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(subtitle, style: TextStyle(fontSize: 12, color: _ts(isDark))),
          const SizedBox(height: 10),
          for (final s in [heading1, heading2, heading3, heading4, heading5])
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                s,
                style: TextStyle(fontSize: 13, color: _tp(isDark), height: 1.4),
              ),
            ),
        ],
      ),
    );
  }
}
