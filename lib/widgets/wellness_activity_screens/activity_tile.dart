import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/models/activity_model.dart';
import 'package:mindcare_chatbot/models/activity_tag_model.dart';
import 'package:mindcare_chatbot/models/exercise_card_model.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/tagchip.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/timechip.dart';

class ActivityTile extends StatelessWidget {
  final ExerciseCardModel activity;
  final VoidCallback onTap;

  const ActivityTile({super.key, required this.activity, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _bd(isDark)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: _violet.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Image.asset(activity.imagePath, fit: BoxFit.contain),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          activity.title,
                          style: TextStyle(
                            color: _tp(isDark),
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 8),
                        TimeChip(text: activity.time),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      activity.description,
                      style: TextStyle(
                        color: _ts(isDark),
                        fontSize: 12,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: activity.tags
                          .map(
                            (tag) =>
                                TagChip(text: tag.name, bgColor: tag.bgColor),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: _violet.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: _violet.withOpacity(0.35)),
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: _violetLight,
                  size: 22,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
