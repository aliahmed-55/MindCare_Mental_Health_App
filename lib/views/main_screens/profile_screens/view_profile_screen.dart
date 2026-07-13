import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/viewmodels/view_profile_controller.dart';
import 'package:mindcare_chatbot/routes/app_routes.dart';

class ViewProfileScreen extends StatelessWidget {
  ViewProfileScreen({super.key});

  final ProfileController controller = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sw = MediaQuery.of(context).size.width;
    final avatarR = (sw * 0.14).clamp(44.0, 72.0);

    return Scaffold(
      backgroundColor: _bg(isDark),
      appBar: _sharedAppBar(
        context: context,
        isDark: isDark,
        title: 'view_profile'.tr,
        subtitle: 'Here you can view your profile',
        iconAsset: 'assets/images/user.png',
        gradColors: [_accentBlue, _violet],
      ),
      body: Container(
        color: _bg(isDark),
        child: SafeArea(
          child: Obx(
            () => controller.isLoading.value
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _bc(isDark),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: _bd(isDark)),
                        boxShadow: [
                          BoxShadow(
                            color: _violet.withOpacity(isDark ? 0.10 : 0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Obx(() {
                            final imageUrl = controller.profileImageUrl.value
                                .trim();

                            return Container(
                              width: avatarR * 2,
                              height: avatarR * 2,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: imageUrl.isEmpty
                                    ? const LinearGradient(
                                        colors: [_accentBlue, _violet],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      )
                                    : null,
                                boxShadow: [
                                  BoxShadow(
                                    color: _violet.withOpacity(0.35),
                                    blurRadius: 16,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: imageUrl.isNotEmpty
                                    ? Image.network(
                                        imageUrl,
                                        width: avatarR * 2,
                                        height: avatarR * 2,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Container(
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      _accentBlue,
                                                      _violet,
                                                    ],
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                  ),
                                                ),
                                                child: Icon(
                                                  Icons.person_outline_rounded,
                                                  color: Colors.white,
                                                  size: avatarR,
                                                ),
                                              );
                                            },
                                      )
                                    : Icon(
                                        Icons.person_outline_rounded,
                                        color: Colors.white,
                                        size: avatarR,
                                      ),
                              ),
                            );
                          }),

                          const SizedBox(height: 10),

                          Text(
                            'profile_photo'.tr,
                            style: TextStyle(fontSize: 12, color: _tm(isDark)),
                          ),

                          const SizedBox(height: 20),

                          _InfoTile(
                            icon: Icons.person_outline_rounded,
                            label: 'name_label'.tr,
                            value: controller.name.value.isEmpty
                                ? "User"
                                : controller.name.value,
                            color: _accentBlue,
                            isDark: isDark,
                          ),

                          const SizedBox(height: 10),

                          _InfoTile(
                            icon: Icons.email_outlined,
                            label: 'email_label'.tr,
                            value: controller.email.value.isEmpty
                                ? "No email found"
                                : controller.email.value,
                            color: _violetLight,
                            isDark: isDark,
                          ),

                          const SizedBox(height: 10),

                          _InfoTile(
                            icon: Icons.calendar_month_outlined,
                            label: 'joined_label'.tr,
                            value: controller.joinedDate.value.isEmpty
                                ? "-"
                                : controller.joinedDate.value,
                            color: _accentGreen,
                            isDark: isDark,
                          ),

                          const SizedBox(height: 24),

                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [_violet, _teal],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(25),
                                boxShadow: [
                                  BoxShadow(
                                    color: _violet.withOpacity(0.40),
                                    blurRadius: 14,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                ),
                                onPressed: () {
                                  if (controller.isGuest) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('guest_register'.tr),
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                    return;
                                  }

                                  Get.toNamed(AppRoutes.editProfile);
                                },
                                child: Text(
                                  'edit_btn'.tr,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgInput = Color(0xFF1C2333);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _violetLight = Color(0xFFA855F7);
const _accentBlue = Color(0xFF3B82F6);
const _accentGreen = Color(0xFF10B981);
const _accentAmber = Color(0xFFFFB547);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _txtMDark = Color(0xFF4B5A7A);
const _glass = Color(0x22FFFFFF);

const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _bgInputLight = Color(0xFFF0F4FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bi(bool d) => d ? _bgInput : _bgInputLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;
Color _el(bool d) => d ? const Color(0xFF1A2236) : _bgElLight;

PreferredSizeWidget _sharedAppBar({
  required BuildContext context,
  required bool isDark,
  required String title,
  required String subtitle,
  required String iconAsset,
  required List<Color> gradColors,
}) {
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
            gradient: LinearGradient(
              colors: gradColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Image.asset(
              iconAsset,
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
                title,
                style: TextStyle(
                  color: txtP,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                subtitle,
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

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final bool isDark;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 14),
    decoration: BoxDecoration(
      color: color.withOpacity(0.08),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: color.withOpacity(0.22)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: _tm(isDark),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: TextStyle(fontSize: 14, color: _tp(isDark)),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
