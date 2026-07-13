import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/viewmodels/home_controller.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/viewmodels/streak_controller.dart';
import 'package:mindcare_chatbot/viewmodels/wellness_controller.dart';
import 'package:mindcare_chatbot/data/home_card_data.dart';
import 'package:mindcare_chatbot/routes/app_routes.dart';
import 'package:mindcare_chatbot/services/auth_services.dart';

enum ProfileMenuOption { view, edit, settings, privacy, logout }

// ── Theme helper — returns correct color for dark/light ──────
Color _c(BuildContext ctx, Color dark, Color light) =>
    Theme.of(ctx).brightness == Brightness.dark ? dark : light;

// ── Dark palette constants (unchanged) ───────────────────────
const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgEl = Color(0xFF1A2236);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _rose = Color(0xFFFF4D8D);
const _amber = Color(0xFFFFB547);
const _green = Color(0xFF00D68F);
const _blue = Color(0xFF3B82F6);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _glass = Color(0x22FFFFFF);

// ── Light palette constants ───────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _borderLight = Color(0xFFDDD6FE);

// ════════════════════════════════════════════════════════════
//  HOME SCREEN
// ════════════════════════════════════════════════════════════

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController controller = Get.put(HomeController());
  final StreakController streakController = Get.put(StreakController());
  final AuthService _authService = AuthService();
  final WellnessController wellnessController = Get.put(WellnessController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _c(context, _bgDark, _bgLight),
      appBar: _buildAppBar(context, isDark),
      body: Stack(
        children: [
          _ambientOrbs(isDark),
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _greetingSection(context, isDark),
                  const SizedBox(height: 22),
                  _progressCard(context, isDark),
                  const SizedBox(height: 26),
                  _sectionHeader(context, isDark),
                  const SizedBox(height: 16),
                  _featureGrid(context, isDark),
                  const SizedBox(height: 26),
                  _quoteCard(context, isDark), // <-- replaced daily tip
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── APP BAR (unchanged) ────────────────────────────────────
  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDark) {
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;
    final bg = isDark ? _bgCard : _bgCardLight;

    return AppBar(
      backgroundColor: bg,
      elevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_violet, _teal],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(
                  color: _violet.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Image.asset(
                'assets/images/MindCare logo.png',
                color: Colors.white,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MindCare',
                style: TextStyle(
                  color: txtP,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              Obx(
                () => Text(
                  controller.welcomeMessage,
                  style: TextStyle(color: txtS, fontSize: 11),
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        PopupMenuButton<ProfileMenuOption>(
          color: bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: isDark ? _glass : _borderLight),
          ),
          icon: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.07) : _bgElLight,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: isDark ? _glass : _borderLight),
            ),
            child: Icon(
              Icons.more_vert,
              color: isDark ? _txtSDark : _txtSLight,
              size: 20,
            ),
          ),
          onSelected: (v) async {
            switch (v) {
              case ProfileMenuOption.view:
                Get.toNamed(AppRoutes.viewProfile);
                break;
              case ProfileMenuOption.edit:
                Get.toNamed(AppRoutes.editProfile);
                break;
              case ProfileMenuOption.settings:
                Get.toNamed(AppRoutes.settings);
                break;
              case ProfileMenuOption.privacy:
                Get.toNamed(AppRoutes.privacy);
                break;
              case ProfileMenuOption.logout:
                await _authService.logout();
                Get.snackbar(
                  'logged_out'.tr,
                  'logout_message'.tr,
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: _teal.withOpacity(0.9),
                  colorText: Colors.white,
                );
                Get.offAllNamed(AppRoutes.login);
            }
          },
          itemBuilder: (_) => [
            _menuItem(
              ProfileMenuOption.view,
              Icons.person_outline_rounded,
              'view_profile'.tr,
              _teal,
              isDark,
            ),
            _menuItem(
              ProfileMenuOption.edit,
              Icons.edit_outlined,
              'edit_profile'.tr,
              _violet,
              isDark,
            ),
            _menuItem(
              ProfileMenuOption.settings,
              Icons.settings_outlined,
              'settings'.tr,
              _blue,
              isDark,
            ),
            _menuItem(
              ProfileMenuOption.privacy,
              Icons.lock_outline_rounded,
              'privacy'.tr,
              _amber,
              isDark,
            ),
            PopupMenuItem(
              value: ProfileMenuOption.logout,
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: _rose.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Icon(
                      Icons.logout_outlined,
                      color: _rose,
                      size: 17,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'logout'.tr,
                    style: const TextStyle(
                      color: _rose,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(width: 10),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: isDark ? _glass : _borderLight.withOpacity(0.5),
        ),
      ),
    );
  }

  PopupMenuItem<ProfileMenuOption> _menuItem(
    ProfileMenuOption v,
    IconData icon,
    String label,
    Color color,
    bool isDark,
  ) => PopupMenuItem(
    value: v,
    child: Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            color: isDark ? _txtPDark : _txtPLight,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );

  // ── AMBIENT ORBS (unchanged) ──────────────────────────────
  Widget _ambientOrbs(bool isDark) {
    if (!isDark) return const SizedBox.shrink();
    return Stack(
      children: [
        Positioned(
          top: -60,
          left: -40,
          child: Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [_violet.withOpacity(0.18), Colors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          top: 280,
          right: -50,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [_teal.withOpacity(0.12), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── GREETING SECTION (dynamic) ────────────────────────────
  Widget _greetingSection(BuildContext context, bool isDark) {
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: _teal.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _teal.withOpacity(0.35)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('✨', style: TextStyle(fontSize: 11)),
              const SizedBox(width: 4),
              Text(
                controller.greetingKey.tr, // <-- dynamic
                style: const TextStyle(
                  color: _teal,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'how_can_help'.tr,
          style: TextStyle(
            color: txtP,
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'choose_activity'.tr,
          style: TextStyle(color: txtS, fontSize: 13, height: 1.5),
        ),
      ],
    );
  }

  // ── PROGRESS CARD (unchanged) ─────────────────────────────
  Widget _progressCard(BuildContext context, bool isDark) {
    final MoodController mc = Get.put(MoodController());
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: isDark
            ? LinearGradient(
                colors: [_violet.withOpacity(0.20), _teal.withOpacity(0.08)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : LinearGradient(
                colors: [_violet.withOpacity(0.08), _teal.withOpacity(0.05)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDark ? _violet.withOpacity(0.3) : _borderLight,
        ),
        boxShadow: [
          BoxShadow(
            color: _violet.withOpacity(isDark ? 0.10 : 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'todays_progress'.tr,
                style: TextStyle(
                  color: txtP,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _teal.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _teal.withOpacity(0.4)),
                ),
                child: Text(
                  'today'.tr,
                  style: const TextStyle(
                    color: _teal,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Obx(
                  () => _statBox(
                    mc.todayMoodCount.toString(),
                    'mood_checks'.tr,
                    _blue,
                    isDark,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Obx(
                  () => _statBox(
                    wellnessController.totalMinutes.value.toString(),
                    'mins_meditation'.tr,
                    _green,
                    isDark,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Obx(
                  () => _statBox(
                    streakController.currentStreak.value.toString(),
                    'day_streak'.tr,
                    _rose,
                    isDark,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox(String value, String label, Color color, bool isDark) =>
      Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.10),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.28)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 26,
                fontWeight: FontWeight.w800,
                height: 1.0,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark ? _txtSDark : _txtSLight,
                fontSize: 11,
                height: 1.35,
              ),
            ),
          ],
        ),
      );

  // ── SECTION HEADER (unchanged) ────────────────────────────
  Widget _sectionHeader(BuildContext context, bool isDark) {
    final txtP = isDark ? _txtPDark : _txtPLight;
    return Row(
      children: [
        Container(
          width: 3,
          height: 20,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [_violet, _teal],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'how_help_today'.tr,
            style: TextStyle(
              color: txtP,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // ── FEATURE GRID (unchanged) ──────────────────────────────
  Widget _featureGrid(BuildContext context, bool isDark) {
    final sw = MediaQuery.of(context).size.width;
    final cols = sw < 600
        ? 2
        : sw < 900
        ? 3
        : 4;

    final cards = [
      _HomeCardData(
        imagePath: 'assets/images/MindCare logo.png',
        title: 'card_chatbot'.tr,
        subtitle: 'card_chatbot_sub'.tr,
        gradStart: const Color(0xFF3B82F6),
        gradEnd: const Color(0xFF06B6D4),
        route: AppRoutes.chat,
      ),
      _HomeCardData(
        imagePath: 'assets/images/like.png',
        title: 'card_mood'.tr,
        subtitle: 'card_mood_sub'.tr,
        gradStart: const Color(0xFFFF4D8D),
        gradEnd: const Color(0xFFEC4899),
        route: AppRoutes.mood,
      ),
      _HomeCardData(
        imagePath: 'assets/images/heartbeat.png',
        title: 'card_wellness'.tr,
        subtitle: 'card_wellness_sub'.tr,
        gradStart: const Color(0xFF00D68F),
        gradEnd: const Color(0xFF059669),
        route: AppRoutes.wellness,
      ),
      _HomeCardData(
        imagePath: 'assets/images/close.png',
        title: 'card_quotes'.tr,
        subtitle: 'card_quotes_sub'.tr,
        gradStart: const Color(0xFF7C3AED),
        gradEnd: const Color(0xFF9333EA),
        route: AppRoutes.quotes,
      ),
      _HomeCardData(
        imagePath: 'assets/images/book.png',
        title: 'card_resources'.tr,
        subtitle: 'card_resources_sub'.tr,
        gradStart: const Color(0xFF7C3AED),
        gradEnd: const Color(0xFF5B21B6),
        route: AppRoutes.resources,
      ),
      _HomeCardData(
        imagePath: 'assets/images/emergency.png',
        title: 'card_emergency'.tr,
        subtitle: 'card_emergency_sub'.tr,
        gradStart: const Color(0xFFFF4D8D),
        gradEnd: const Color(0xFFC0001A),
        route: AppRoutes.emergency,
      ),
      _HomeCardData(
        imagePath: 'assets/images/MindCare logo.png',
        title: 'card_emotion'.tr,
        subtitle: 'card_emotion_sub'.tr,
        gradStart: const Color(0xFFF59E0B),
        gradEnd: const Color(0xFFF97316),
        route: AppRoutes.emotionDetector,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.82,
      ),
      itemCount: cards.length,
      itemBuilder: (_, i) => _HomeFeatureCard(data: cards[i], isDark: isDark),
    );
  }

  // ── QUOTE CARD (replaces old daily tip) ────────────────────
  Widget _quoteCard(BuildContext context, bool isDark) {
    final txtS = isDark ? _txtSDark : _txtSLight;

    return Obx(
      () => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [_teal.withOpacity(0.10), _violet.withOpacity(0.08)]
                : [_teal.withOpacity(0.06), _violet.withOpacity(0.04)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isDark ? _teal.withOpacity(0.25) : _borderLight,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _teal.withOpacity(0.14),
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: _teal.withOpacity(0.30)),
              ),
              child: const Icon(
                Icons.format_quote_rounded,
                color: _teal,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'quote_of_moment'.tr, // add this translation key
                    style: const TextStyle(
                      color: _teal,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    controller.currentQuote.value,
                    style: TextStyle(color: txtS, fontSize: 12, height: 1.45),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  Internal card data model (unchanged)
// ════════════════════════════════════════════════════════════

class _HomeCardData {
  final String imagePath, title, subtitle, route;
  final Color gradStart, gradEnd;
  const _HomeCardData({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.gradStart,
    required this.gradEnd,
    required this.route,
  });
}

// ════════════════════════════════════════════════════════════
//  HOME FEATURE CARD (unchanged)
// ════════════════════════════════════════════════════════════

class _HomeFeatureCard extends StatefulWidget {
  final _HomeCardData data;
  final bool isDark;
  const _HomeFeatureCard({required this.data, required this.isDark});

  @override
  State<_HomeFeatureCard> createState() => _HomeFeatureCardState();
}

class _HomeFeatureCardState extends State<_HomeFeatureCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scale = Tween<double>(
      begin: 1.0,
      end: 0.94,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    final isDark = widget.isDark;
    final bg = isDark ? _bgCard : Colors.white;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;

    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        Get.toNamed(d.route);
      },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: d.gradStart.withOpacity(isDark ? 0.25 : 0.20),
            ),
            boxShadow: [
              BoxShadow(
                color: d.gradStart.withOpacity(isDark ? 0.12 : 0.08),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [d.gradStart, d.gradEnd],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: d.gradStart.withOpacity(0.42),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(11),
                  child: Image.asset(
                    d.imagePath,
                    color: Colors.white,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                d.title,
                style: TextStyle(
                  color: txtP,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Text(
                d.subtitle,
                style: TextStyle(color: txtS, fontSize: 11, height: 1.3),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),
              Container(
                height: 34,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: d.gradStart.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: d.gradStart.withOpacity(0.40)),
                ),
                child: Center(
                  child: Text(
                    'start'.tr,
                    style: TextStyle(
                      color: d.gradStart,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  PROGRESS CARD (unchanged, but kept for completeness)
// ════════════════════════════════════════════════════════════

class ProgressCard extends StatelessWidget {
  final double width;
  final double height;
  const ProgressCard({super.key, required this.width, required this.height});

  String _todayLabel() {
    final now = DateTime.now();
    const m = [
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
    return '${m[now.month - 1]} ${now.day}';
  }

  @override
  Widget build(BuildContext context) {
    final WellnessController wc = Get.find();
    final MoodController mc = Get.find();
    final StreakController sc = Get.find();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;

    return Container(
      width: width,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [_violet.withOpacity(0.20), _teal.withOpacity(0.08)]
              : [_violet.withOpacity(0.08), _teal.withOpacity(0.04)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDark ? _violet.withOpacity(0.30) : _borderLight,
        ),
        boxShadow: [
          BoxShadow(
            color: _violet.withOpacity(isDark ? 0.10 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'todays_progress'.tr,
                style: TextStyle(
                  color: txtP,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _teal.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _teal.withOpacity(0.40)),
                ),
                child: Text(
                  _todayLabel(),
                  style: const TextStyle(
                    color: _teal,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Obx(
                  () => _StatBox(
                    value: mc.todayMoodCount.toString(),
                    label: 'mood_checks'.tr,
                    valueColor: _blue,
                    bgColor: _blue.withOpacity(0.10),
                    borderColor: _blue.withOpacity(0.28),
                    txtSColor: txtS,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Obx(
                  () => _StatBox(
                    value: wc.totalMinutes.value.toString(),
                    label: 'mins_meditation'.tr,
                    valueColor: _green,
                    bgColor: _green.withOpacity(0.10),
                    borderColor: _green.withOpacity(0.28),
                    txtSColor: txtS,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Obx(
                  () => _StatBox(
                    value: sc.currentStreak.value.toString(),
                    label: 'day_streak'.tr,
                    valueColor: _rose,
                    bgColor: _rose.withOpacity(0.10),
                    borderColor: _rose.withOpacity(0.28),
                    txtSColor: txtS,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: _teal.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: _teal.withOpacity(0.30)),
                    ),
                    child: const Icon(
                      Icons.flag_rounded,
                      color: _teal,
                      size: 13,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Text(
                    'daily_goal'.tr,
                    style: TextStyle(
                      color: txtS,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const Text(
                '0%',
                style: TextStyle(
                  color: _teal,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Stack(
              children: [
                Container(
                  height: 6,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.07)
                        : _borderLight.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: 0.0,
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [_violet, _teal]),
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(color: _teal.withOpacity(0.4), blurRadius: 6),
                      ],
                    ),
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

class _StatBox extends StatelessWidget {
  final String value, label;
  final Color valueColor, bgColor, borderColor, txtSColor;
  const _StatBox({
    required this.value,
    required this.label,
    required this.valueColor,
    required this.bgColor,
    required this.borderColor,
    required this.txtSColor,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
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
            color: valueColor,
            fontSize: 26,
            fontWeight: FontWeight.w800,
            height: 1.0,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 5),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(color: txtSColor, fontSize: 11, height: 1.35),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}

// ════════════════════════════════════════════════════════════
//  REUSABLE BUTTON (unchanged)
// ════════════════════════════════════════════════════════════

class ReusableButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color color;
  const ReusableButton({
    super.key,
    required this.text,
    required this.onTap,
    this.color = _violet,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 46,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.38),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ),
  );
}
