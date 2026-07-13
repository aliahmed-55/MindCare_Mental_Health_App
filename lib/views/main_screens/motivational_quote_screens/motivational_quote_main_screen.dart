import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/widgets/motivational_quote_screen/motivational_quote_card.dart';
import 'package:mindcare_chatbot/widgets/motivational_quote_screen/motivational_quote_tabs.dart';
import 'package:mindcare_chatbot/widgets/motivational_quote_screen/recent_quote_card.dart';
import 'package:share_plus/share_plus.dart';
import 'package:mindcare_chatbot/viewmodels/motivational_controller.dart';
import 'package:mindcare_chatbot/models/motivational_card_model.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:mindcare_chatbot/viewmodels/motivational_controller.dart';
import 'package:mindcare_chatbot/models/motivational_card_model.dart';

// ── Dark palette constants ────────────────────────────────────
const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgSurf = Color(0xFF162032);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _violetLight = Color(0xFFA855F7);
const _accentAmber = Color(0xFFFFB547);
const _accentRose = Color(0xFFFF4D8D);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _txtMDark = Color(0xFF4B5A7A);
const _borderDark = Color(0x1FFFFFFF);

// ── Light palette constants ───────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

// ── Theme helpers ─────────────────────────────────────────────
Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bd(bool d) => d ? _borderDark : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;
Color _el(bool d) => d ? _bgSurf : _bgElLight;

// ════════════════════════════════════════════════════════════
//  MotivationalQuoteMainScreen
// ════════════════════════════════════════════════════════════

class MotivationalQuoteMainScreen extends StatefulWidget {
  const MotivationalQuoteMainScreen({super.key});

  @override
  State<MotivationalQuoteMainScreen> createState() =>
      _MotivationalQuoteMainScreenState();
}

class _MotivationalQuoteMainScreenState
    extends State<MotivationalQuoteMainScreen> {
  final controller = Get.put(MotivationalController());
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
      appBar: _buildAppBar(isDark),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: _bg(isDark),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final hPad = w < 400 ? 14.0 : 16.0;

            return Stack(
              children: [
                // ── Ambient glows (dark only) ──────────────────
                if (isDark) ...[
                  Positioned(
                    top: -60,
                    right: -50,
                    child: _GlowBlob(
                      size: w * 0.55,
                      color: _violet.withOpacity(0.28),
                    ),
                  ),
                  Positioned(
                    bottom: 80,
                    left: -50,
                    child: _GlowBlob(
                      size: w * 0.45,
                      color: _teal.withOpacity(0.18),
                    ),
                  ),
                ],

                // ── Scrollable content ─────────────────────────
                SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(hPad, 10, hPad, 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Offline badge ────────────────────────
                      Obx(() {
                        if (!controller.isOfflineMode.value) {
                          return const SizedBox.shrink();
                        }
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: _accentAmber.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _accentAmber.withOpacity(0.35),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.wifi_off_rounded,
                                size: 13,
                                color: _accentAmber,
                              ),
                              const SizedBox(width: 7),
                              Flexible(
                                child: Text(
                                  'offline_quotes'.tr,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: _accentAmber,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      Obx(() {
                        final info = _getQuoteMoodInfo();
                        return _MoodBasedQuoteCard(
                          isDark: isDark,
                          mood: info['mood']!,
                          category: info['category']!,
                          message: info['message']!,
                          color: info['color'] as Color,
                        );
                      }),
                      const SizedBox(height: 14),

                      // ── Category tabs ────────────────────────
                      MotivationalQuoteTabs(
                        isDark: isDark,
                        controller: controller,
                      ),
                      const SizedBox(height: 20),

                      // ── Main quote card ──────────────────────
                      Obx(() {
                        if (controller.isLoading.value &&
                            controller.filteredQuotes.isEmpty) {
                          return _LoadingCard(isDark: isDark);
                        }
                        if (controller.filteredQuotes.isEmpty) {
                          return _EmptyCard(isDark: isDark);
                        }
                        return MotivationalQuoteCard(
                          quote: controller
                              .filteredQuotes[controller.currentIndex.value],
                          isDark: isDark,
                        );
                      }),
                      const SizedBox(height: 20),

                      // ── Action row: Fav | Next | Bookmark ────
                      Obx(() {
                        if (controller.filteredQuotes.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        final quote = controller
                            .filteredQuotes[controller.currentIndex.value];
                        final isFav = controller.favoriteQuotes.any(
                          (q) => q.id == quote.id,
                        );
                        final inPlaylist = controller.playlistQuotes.any(
                          (q) => q.id == quote.id,
                        );

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _CircleActionBtn(
                              icon: isFav
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: _accentRose,
                              isActive: isFav,
                              onTap: controller.toggleFavorite,
                              isDark: isDark,
                            ),
                            const SizedBox(width: 14),
                            _GradientNextBtn(onTap: controller.nextQuote),
                            const SizedBox(width: 14),
                            _CircleActionBtn(
                              icon: inPlaylist
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              color: _teal,
                              isActive: inPlaylist,
                              onTap: controller.togglePlaylist,
                              isDark: isDark,
                            ),
                          ],
                        );
                      }),
                      const SizedBox(height: 14),

                      // ── Share ────────────────────────────────
                      Obx(() {
                        if (controller.filteredQuotes.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        return Center(
                          child: _ShareBtn(
                            isDark: isDark,
                            onTap: () async {
                              final q =
                                  controller.filteredQuotes[controller
                                      .currentIndex
                                      .value];
                              try {
                                await SharePlus.instance.share(
                                  ShareParams(
                                    text: '${q.title}\n\n${q.description}',
                                    subject: 'daily_inspiration'.tr,
                                  ),
                                );
                              } catch (e) {
                                Get.snackbar('error'.tr, 'Sharing failed: $e');
                              }
                            },
                          ),
                        );
                      }),
                      const SizedBox(height: 30),

                      // ── Recent Quotes label ──────────────────
                      _SectionLabel(text: 'recent_quotes'.tr, isDark: isDark),
                      const SizedBox(height: 12),

                      // ── Recent Quotes list ───────────────────
                      Obx(() {
                        if (controller.recentQuotes.isEmpty) {
                          return _EmptyRecentCard(isDark: isDark);
                        }
                        return Column(
                          children: controller.recentQuotes
                              .take(3)
                              .map(
                                (q) =>
                                    RecentQuoteCard(quote: q, isDark: isDark),
                              )
                              .toList(),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(bool isDark) {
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
                colors: [_violet, _violetLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Image.asset(
                'assets/images/close.png',
                height: 20,
                width: 20,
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
                  'daily_inspiration'.tr,
                  style: TextStyle(
                    color: txtP,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  'lift_spirit'.tr,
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

  Map<String, dynamic> _getQuoteMoodInfo() {
    if (moodController.moodHistory.isEmpty) {
      return {
        'mood': 'No mood detected yet',
        'category': 'All',
        'message':
            'Track your mood first, then MindCare will select quotes according to your emotional state.',
        'color': _violet,
      };
    }

    final history = moodController.moodHistory.toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    final latest = history.first;
    final mood = latest.mood;
    final triggers = latest.triggers.join(' ').toLowerCase();

    String category = 'Motivation';
    String message =
        'MindCare selected motivational quotes based on your latest mood.';
    Color color = _violet;

    if (triggers.contains('stress') ||
        triggers.contains('anxiety') ||
        triggers.contains('sleep') ||
        triggers.contains('health')) {
      category = 'Self-Care';
      message =
          'MindCare selected self-care quotes because your latest mood needs calm support.';
      color = _teal;
    } else if (mood == 'Very Sad') {
      category = 'Hope';
      message =
          'MindCare selected hope-based quotes because your latest mood is very low.';
      color = _accentAmber;
    } else if (mood == 'Sad') {
      category = 'Healing';
      message =
          'MindCare selected healing quotes because your latest mood is sad.';
      color = _accentRose;
    } else if (mood == 'Neutral') {
      category = 'Self-Care';
      message =
          'MindCare selected self-care quotes to help you maintain balance.';
      color = _teal;
    } else if (mood == 'Happy') {
      category = 'Positivity';
      message =
          'MindCare selected positive quotes to help you keep this good mood.';
      color = _accentAmber;
    } else if (mood == 'Very Happy') {
      category = 'Motivation';
      message =
          'MindCare selected motivational quotes to support your positive energy.';
      color = _violetLight;
    }

    return {
      'mood': mood,
      'category': category,
      'message': message,
      'color': color,
    };
  }
}

// ════════════════════════════════════════════════════════════
//  Private small widgets (same as original, theme-aware)
// ════════════════════════════════════════════════════════════

class _CircleActionBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final bool isActive;
  final VoidCallback onTap;
  final bool isDark;

  const _CircleActionBtn({
    required this.icon,
    required this.color,
    required this.isActive,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: isActive ? color.withOpacity(0.18) : _bc(isDark),
        shape: BoxShape.circle,
        border: Border.all(
          color: isActive ? color.withOpacity(0.60) : _bd(isDark),
          width: isActive ? 1.5 : 1,
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: color.withOpacity(0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : [],
      ),
      child: Icon(icon, color: color, size: 22),
    ),
  );
}

class _GradientNextBtn extends StatelessWidget {
  final VoidCallback onTap;
  const _GradientNextBtn({required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 13),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_violet, _teal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: _violet.withOpacity(0.40),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Text(
        'next_quote'.tr,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    ),
  );
}

class _ShareBtn extends StatelessWidget {
  final VoidCallback onTap;
  final bool isDark;
  const _ShareBtn({required this.onTap, required this.isDark});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 11),
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: _bd(isDark)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.upload_rounded, color: _ts(isDark), size: 16),
          const SizedBox(width: 7),
          Text(
            'share_quote'.tr,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _ts(isDark),
            ),
          ),
        ],
      ),
    ),
  );
}

class _LoadingCard extends StatelessWidget {
  final bool isDark;
  const _LoadingCard({required this.isDark});

  @override
  Widget build(BuildContext context) => Container(
    height: 180,
    decoration: BoxDecoration(
      color: _bc(isDark),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: _bd(isDark)),
    ),
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: _violet, strokeWidth: 2),
          const SizedBox(height: 14),
          Text(
            'loading_quotes'.tr,
            style: TextStyle(color: _ts(isDark), fontSize: 14),
          ),
        ],
      ),
    ),
  );
}

class _EmptyCard extends StatelessWidget {
  final bool isDark;
  const _EmptyCard({required this.isDark});

  @override
  Widget build(BuildContext context) => Container(
    height: 160,
    decoration: BoxDecoration(
      color: _bc(isDark),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: _bd(isDark)),
    ),
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('😔', style: TextStyle(fontSize: 40)),
          const SizedBox(height: 10),
          Text(
            'no_quotes'.tr,
            style: TextStyle(
              color: _tp(isDark),
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

class _EmptyRecentCard extends StatelessWidget {
  final bool isDark;
  const _EmptyRecentCard({required this.isDark});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: _bc(isDark),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: _bd(isDark)),
    ),
    child: Row(
      children: [
        Icon(Icons.format_quote_rounded, color: _tm(isDark), size: 26),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'no_recent_quotes'.tr,
            style: TextStyle(color: _ts(isDark), fontSize: 13, height: 1.5),
          ),
        ),
      ],
    ),
  );
}

class _GlowBlob extends StatelessWidget {
  final double size;
  final Color color;
  const _GlowBlob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, Colors.transparent],
          stops: const [0, 0.7],
        ),
      ),
    ),
  );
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

class _MoodBasedQuoteCard extends StatelessWidget {
  final bool isDark;
  final String mood;
  final String category;
  final String message;
  final Color color;

  const _MoodBasedQuoteCard({
    required this.isDark,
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
            child: Icon(Icons.psychology_alt_rounded, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mood Based Quote',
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
