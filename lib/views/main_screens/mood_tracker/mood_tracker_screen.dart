import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/views/main_screens/mood_tracker/graph_tab.dart';
import 'package:mindcare_chatbot/views/main_screens/mood_tracker/history_tab.dart';
import 'package:mindcare_chatbot/views/main_screens/mood_tracker/mood_tab.dart';

// ── Palettes ──────────────────────────────────────────────────
const _bgCard = Color(0xFF111827);
const _bgCardLight = Color(0xFFFFFFFF);
const _teal = Color(0xFF00E5CC);
const _accentPink = Color(0xFFEC4899);
const _accentRed = Color(0xFFF43F5E);
const _txtPDark = Color(0xFFF0F4FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSDark = Color(0xFF8B9CC8);
const _txtSLight = Color(0xFF6B7280);
const _glass = Color(0x22FFFFFF);
const _borderLight = Color(0xFFDDD6FE);
const _bgDark = Color(0xFF0A0E1A);
const _bgLight = Color(0xFFF5F3FF);

class MoodTracker extends StatefulWidget {
  const MoodTracker({super.key});

  @override
  State<MoodTracker> createState() => _MoodTrackerState();
}

class _MoodTrackerState extends State<MoodTracker>
    with SingleTickerProviderStateMixin {
  final MoodController controller = Get.put(MoodController());
  late TabController tabController;

  @override
  void initState() {
    Get.put(MoodController());
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sw = MediaQuery.of(context).size.width;
    final isMobile = sw < 600;
    final isTablet = sw >= 600 && sw < 1024;
    final isDesktop = sw >= 1024;
    final bg = isDark ? _bgDark : _bgLight;
    final appBarBg = isDark ? _bgCard : _bgCardLight;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;
    final bdr = isDark ? _glass : _borderLight.withOpacity(0.5);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: appBarBg,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.06)
                  : const Color(0xFFEEF2FF),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: bdr),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: txtS,
              size: 16,
            ),
          ),
        ),
        title: Row(
          children: [
            // Icon badge
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                gradient: const LinearGradient(
                  colors: [_accentPink, _accentRed],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/like.png',
                  height: 22,
                  width: 22,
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
                    'mood_tracker'.tr,
                    style: TextStyle(
                      color: txtP,
                      fontSize: isMobile ? 18 : 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    'track_emotional'.tr,
                    style: TextStyle(color: txtS, fontSize: isMobile ? 10 : 11),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(46),
          child: Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: bdr)),
            ),
            child: TabBar(
              controller: tabController,
              indicatorColor: _accentPink,
              indicatorWeight: 2,
              labelColor: _accentPink,
              unselectedLabelColor: txtS,
              labelStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: isMobile ? 13 : 14,
              ),
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: isMobile ? 13 : 14,
              ),
              tabs: [
                Tab(text: 'mood_tab'.tr),
                Tab(text: 'history_tab'.tr),
                Tab(text: 'graph_tab'.tr),
              ],
            ),
          ),
        ),
      ),
      body: isDesktop
          ? TabBarView(
              controller: tabController,
              children: const [MoodTab(), HistoryTab(), GraphTab()],
            )
          : Center(
              child: SizedBox(
                width: isTablet ? 720 : sw,
                child: TabBarView(
                  controller: tabController,
                  children: const [MoodTab(), HistoryTab(), GraphTab()],
                ),
              ),
            ),
    );
  }
}
