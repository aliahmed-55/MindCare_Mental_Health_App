import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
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

class WeeklyMoodGraph extends StatelessWidget {
  const WeeklyMoodGraph({super.key});

  @override
  Widget build(BuildContext context) => _WeeklyMoodGraphContent();
}

class _WeeklyMoodGraphContent extends StatelessWidget {
  final MoodController controller = Get.find<MoodController>();
  _WeeklyMoodGraphContent();

  String _emoji(int s) =>
      const {1: '😢', 2: '🙁', 3: '😐', 4: '🙂', 5: '😄'}[s] ?? '';

  Color _scoreColor(double s) {
    if (s <= 1) return _moodVerySad;
    if (s <= 2) return _moodSad;
    if (s <= 3) return _moodNeutral;
    if (s <= 4) return _moodHappy;
    return _moodVHappy;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final chartH = (w * 0.60).clamp(180.0, 280.0);
        final statFSz = (w * 0.045).clamp(14.0, 22.0);

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 3,
                  height: 20,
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
                Flexible(
                  child: Text(
                    'weekly_overview'.tr,
                    style: TextStyle(
                      color: _tp(isDark),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Legend
            _MoodLegendRow(isDark: isDark),
            const SizedBox(height: 14),

            // Chart card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(8, 16, 12, 10),
              decoration: BoxDecoration(
                color: _bc(isDark),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _bd(isDark)),
                boxShadow: [
                  BoxShadow(
                    color: _violet.withOpacity(isDark ? 0.10 : 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: SizedBox(
                height: chartH,
                child: Obx(() {
                  final moods = controller.weeklyMoods;
                  if (moods.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('😌', style: TextStyle(fontSize: 48)),
                          const SizedBox(height: 10),
                          Text(
                            'no_mood_data'.tr,
                            style: TextStyle(
                              color: _tp(isDark),
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'track_today'.tr,
                            style: TextStyle(color: _ts(isDark), fontSize: 13),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  final scores = moods
                      .map((m) => controller.getMoodScore(m.mood).toDouble())
                      .toList();
                  final highest = scores.reduce((a, b) => a > b ? a : b);
                  final average =
                      scores.reduce((a, b) => a + b) / scores.length;

                  return LineChart(
                    LineChartData(
                      minY: 0.5,
                      maxY: 5.5,
                      clipData: const FlClipData.all(),
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        horizontalInterval: 1,
                        getDrawingHorizontalLine: (_) => FlLine(
                          color: Colors.white.withOpacity(isDark ? 0.05 : 0.02),
                          strokeWidth: 1,
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 30,
                            interval: 1,
                            getTitlesWidget: (v, _) {
                              final s = v.toInt();
                              if (s < 1 || s > 5) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: Text(
                                  _emoji(s),
                                  style: const TextStyle(fontSize: 13),
                                ),
                              );
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 24,
                            getTitlesWidget: (v, _) {
                              const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                              final i = v.toInt();
                              if (i < 0 || i >= days.length) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  days[i],
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: _tm(isDark),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          isCurved: true,
                          curveSmoothness: 0.35,
                          barWidth: 3,
                          gradient: const LinearGradient(
                            colors: [_violet, _teal],
                          ),
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              colors: [
                                _violet.withOpacity(0.20),
                                _teal.withOpacity(0.03),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                          spots: List.generate(
                            scores.length,
                            (i) => FlSpot(i.toDouble(), scores[i]),
                          ),
                          dotData: FlDotData(
                            show: true,
                            getDotPainter: (spot, pct, bar, i) {
                              final isH = spot.y == highest;
                              return FlDotCirclePainter(
                                radius: isH ? 7 : 4.5,
                                color: isH ? _graphHigh : _scoreColor(spot.y),
                                strokeWidth: 2,
                                strokeColor: _bc(isDark),
                              );
                            },
                          ),
                        ),
                      ],
                      extraLinesData: ExtraLinesData(
                        horizontalLines: [
                          HorizontalLine(
                            y: average,
                            color: _graphAvg.withOpacity(0.70),
                            strokeWidth: 1.5,
                            dashArray: [6, 4],
                            label: HorizontalLineLabel(
                              show: true,
                              alignment: Alignment.topRight,
                              padding: const EdgeInsets.only(
                                right: 4,
                                bottom: 3,
                              ),
                              style: const TextStyle(
                                color: _graphAvg,
                                fontWeight: FontWeight.w700,
                                fontSize: 10,
                              ),
                              labelResolver: (l) =>
                                  'Avg ${l.y.toStringAsFixed(1)}',
                            ),
                          ),
                        ],
                      ),
                      lineTouchData: LineTouchData(
                        handleBuiltInTouches: true,
                        touchTooltipData: LineTouchTooltipData(
                          getTooltipColor: (_) => _bgSurface,
                          getTooltipItems: (spots) => spots.map((spot) {
                            final score = spot.y.toInt().clamp(1, 5);
                            return LineTooltipItem(
                              '${_emoji(score)}\n',
                              const TextStyle(fontSize: 18, height: 1.2),
                              children: [
                                TextSpan(
                                  text: score.toString(),
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: _scoreColor(spot.y),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 14),

            // Stats row
            Obx(() {
              final moods = controller.weeklyMoods;
              if (moods.isEmpty) return const SizedBox.shrink();
              final scores = moods
                  .map((m) => controller.getMoodScore(m.mood).toDouble())
                  .toList();
              final avg = scores.reduce((a, b) => a + b) / scores.length;
              final best = scores.reduce((a, b) => a > b ? a : b).toInt();
              final worst = scores.reduce((a, b) => a < b ? a : b).toInt();

              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _StatMini(
                        label: 'Average',
                        value: avg.toStringAsFixed(1),
                        emoji: _emoji(avg.round()),
                        color: _scoreColor(avg),
                        fontSize: statFSz,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatMini(
                        label: 'Best',
                        value: best.toString(),
                        emoji: _emoji(best),
                        color: _accentGreen,
                        fontSize: statFSz,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatMini(
                        label: 'Lowest',
                        value: worst.toString(),
                        emoji: _emoji(worst),
                        color: _moodSad,
                        fontSize: statFSz,
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 14),

            // Insight card
            Obx(() {
              final imp = controller.weeklyImprovement;
              final pos = imp > 0;
              final neu = imp == 0;
              final color = neu
                  ? _teal
                  : pos
                  ? _accentGreen
                  : _accentRed;
              final icon = neu
                  ? Icons.spa_outlined
                  : pos
                  ? Icons.trending_up_rounded
                  : Icons.trending_down_rounded;
              final txt = pos
                  ? 'Mood improved ${imp.toStringAsFixed(0)}% this week 🎉'
                  : imp < 0
                  ? 'Mood dropped ${imp.abs().toStringAsFixed(0)}% this week'
                  : 'Mood consistent this week 🌿';

              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: color.withOpacity(0.25)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, color: color, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        txt,
                        style: TextStyle(
                          fontSize: 13,
                          color: color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }
}

// ── Mood legend ───────────────────────────────────────────────
class _MoodLegendRow extends StatelessWidget {
  final bool isDark;
  const _MoodLegendRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    const items = [
      ('😢', 'V.Sad'),
      ('🙁', 'Sad'),
      ('😐', 'Neutral'),
      ('🙂', 'Happy'),
      ('😄', 'V.Happy'),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: items
          .map(
            (item) => Column(
              children: [
                Text(item.$1, style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 2),
                Text(
                  item.$2,
                  style: TextStyle(fontSize: 9, color: _tm(isDark)),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}

// ── Stat mini card ────────────────────────────────────────────
class _StatMini extends StatelessWidget {
  final String label, value, emoji;
  final Color color;
  final double fontSize;
  const _StatMini({
    required this.label,
    required this.value,
    required this.emoji,
    required this.color,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.22)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              color: color,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 3),
          Text(label, style: TextStyle(fontSize: 10, color: _tm(isDark))),
        ],
      ),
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
