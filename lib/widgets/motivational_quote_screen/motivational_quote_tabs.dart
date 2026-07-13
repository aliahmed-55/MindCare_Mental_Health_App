import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import '../../viewmodels/motivational_controller.dart';

const _bgCard = Color(0xFF111827);

const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);

const _txtSDark = Color(0xFF8B9CC8);

const _borderDark = Color(0x1FFFFFFF);

// ── Light palette constants ───────────────────────────────────

const _bgCardLight = Color(0xFFFFFFFF);

const _txtSLight = Color(0xFF6B7280);

const _borderLight = Color(0xFFDDD6FE);

// ── Theme helpers ─────────────────────────────────────────────

Color _ts(bool d) => d ? _txtSDark : _txtSLight;

Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bd(bool d) => d ? _borderDark : _borderLight.withOpacity(0.6);

class MotivationalQuoteTabs extends StatelessWidget {
  final bool isDark;
  final MotivationalController controller;

  const MotivationalQuoteTabs({
    super.key,
    required this.isDark,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.tabs.length,
        itemBuilder: (_, i) {
          final tab = controller.tabs[i];

          return Obx(() {
            final isSel = controller.selectedTab.value == tab;

            return GestureDetector(
              onTap: () => controller.changeTab(tab),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  gradient: isSel
                      ? const LinearGradient(
                          colors: [_violet, _teal],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: isSel ? null : _bc(isDark),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSel ? Colors.transparent : _bd(isDark),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  tab,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSel ? FontWeight.w700 : FontWeight.w500,
                    color: isSel ? Colors.white : _ts(isDark),
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }
}
