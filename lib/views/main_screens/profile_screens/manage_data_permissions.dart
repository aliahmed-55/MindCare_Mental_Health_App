import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/app_colors.dart';
import 'package:mindcare_chatbot/viewmodels/permission_controller.dart';
import 'package:mindcare_chatbot/widgets/custom_appbar/custom_appbar_screen.dart';

import 'package:mindcare_chatbot/widgets/profile_screens/setting_screen_containers.dart';
import 'package:mindcare_chatbot/widgets/profile_screens/settings_tile.dart';

class ManageDataPermissionsScreen extends StatefulWidget {
  const ManageDataPermissionsScreen({super.key});

  @override
  State<ManageDataPermissionsScreen> createState() =>
      _ManageDataPermissionsScreenState();
}

class _ManageDataPermissionsScreenState
    extends State<ManageDataPermissionsScreen> {
  final controller = Get.put(PermissionController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _bg(isDark),
      appBar: _sharedAppBar(
        context: context,
        isDark: isDark,
        title: 'data_permissions'.tr,
        subtitle: 'manage_subtitle'.tr,
        iconAsset: 'assets/images/padlock.png',
        gradColors: [_accentBlue, _violet],
      ),
      body: Container(
        color: _bg(isDark),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Data Management
                _SectionLabel(text: 'data_management'.tr, isDark: isDark),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: _bc(isDark),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _bd(isDark)),
                  ),
                  child: Column(
                    children: [
                      _NavValueTile(
                        icon: Icons.download_outlined,
                        title: 'download_data'.tr,
                        value: 'download_sub'.tr,
                        color: _accentBlue,
                        isDark: isDark,
                        onTap: () => _showDownloadSheet(isDark),
                      ),
                      _Divider(isDark: isDark),
                      _NavValueTile(
                        icon: Icons.delete_outline_rounded,
                        title: 'clear_chat'.tr,
                        value: 'clear_chat_sub'.tr,
                        color: _accentRed,
                        isDark: isDark,
                        onTap: () => _showClearDialog(isDark),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Permissions
                _SectionLabel(text: 'permissions'.tr, isDark: isDark),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: _bc(isDark),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _bd(isDark)),
                  ),
                  child: Column(
                    children: [
                      Obx(
                        () => _SwitchTile(
                          icon: Icons.camera_alt_outlined,
                          title: 'camera_access'.tr,
                          subtitle: 'camera_sub'.tr,
                          color: _accentGreen,
                          isDark: isDark,
                          value: controller.cameraAccess.value,
                          onChanged: controller.toggleCamera,
                        ),
                      ),
                      _Divider(isDark: isDark),
                      Obx(
                        () => _SwitchTile(
                          icon: Icons.folder_outlined,
                          title: 'storage_access'.tr,
                          subtitle: 'storage_sub'.tr,
                          color: _accentAmber,
                          isDark: isDark,
                          value: controller.storageAccess.value,
                          onChanged: controller.toggleStorage,
                        ),
                      ),
                      _Divider(isDark: isDark),
                      Obx(
                        () => _SwitchTile(
                          icon: Icons.mic_none_rounded,
                          title: 'mic_access'.tr,
                          subtitle: 'mic_sub'.tr,
                          color: _violetLight,
                          isDark: isDark,
                          value: controller.microphoneAccess.value,
                          onChanged: controller.toggleMicrophone,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDownloadSheet(bool isDark) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _bc(isDark),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: _tm(isDark),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Text(
              'download_data_title'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: _tp(isDark),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'download_data_msg'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(color: _ts(isDark), fontSize: 13),
            ),
            const SizedBox(height: 20),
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
                  borderRadius: BorderRadius.circular(30),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () => Get.back(),
                  child: Text(
                    'start_download'.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _showClearDialog(bool isDark) {
    Get.dialog(
      Dialog(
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
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _accentRed.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: _accentRed,
                  size: 28,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'clear_chat_title'.tr,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: _tp(isDark),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'clear_chat_msg'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(color: _ts(isDark), fontSize: 13),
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
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _accentRed,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        'clear'.tr,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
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
const _bgInput = Color(0xFF1C2333);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _violetLight = Color(0xFFA855F7);
const _accentBlue = Color(0xFF3B82F6);
const _accentGreen = Color(0xFF10B981);
const _accentAmber = Color(0xFFFFB547);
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

// ════════════════════════════════════════════════════════════
//  Shared AppBar builder
// ════════════════════════════════════════════════════════════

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

// ════════════════════════════════════════════════════════════
//  Reusable tile widgets
// ════════════════════════════════════════════════════════════

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label, value;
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

class _ProfileField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final Color accentColor;
  final bool obscureText;
  final TextInputType keyboardType;
  final bool isDark;

  const _ProfileField({
    required this.label,
    required this.controller,
    required this.icon,
    required this.accentColor,
    required this.isDark,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    obscureText: obscureText,
    keyboardType: keyboardType,
    style: TextStyle(color: _tp(isDark), fontSize: 14),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: accentColor, fontSize: 13),
      prefixIcon: Icon(icon, color: accentColor, size: 20),
      suffixIcon: obscureText
          ? Icon(Icons.visibility_off_outlined, color: _tm(isDark), size: 18)
          : null,
      filled: true,
      fillColor: accentColor.withOpacity(0.06),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: accentColor.withOpacity(0.25)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: accentColor, width: 1.5),
      ),
    ),
  );
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final Color color;
  final bool value, isDark;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.value,
    required this.onChanged,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    child: Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _tp(isDark),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: _ts(isDark)),
              ),
            ],
          ),
        ),
        Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeColor: color,
          activeTrackColor: color.withOpacity(0.30),
          inactiveThumbColor: _tm(isDark),
          inactiveTrackColor: _el(isDark),
        ),
      ],
    ),
  );
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final Color color;
  final VoidCallback onTap;
  final bool isDark;

  const _NavTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _tp(isDark),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: _ts(isDark)),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded, color: _tm(isDark), size: 15),
        ],
      ),
    ),
  );
}

class _NavValueTile extends StatelessWidget {
  final IconData icon;
  final String title, value;
  final Color color;
  final VoidCallback onTap;
  final bool isDark;

  const _NavValueTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _tp(isDark),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 12,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded, color: _tm(isDark), size: 15),
        ],
      ),
    ),
  );
}

class _LangTile extends StatelessWidget {
  final String title;
  final bool isSelected, isDark;
  const _LangTile({
    required this.title,
    required this.isSelected,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 180),
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
    decoration: BoxDecoration(
      color: isSelected ? _violet.withOpacity(0.15) : _el(isDark),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: isSelected ? _violet.withOpacity(0.55) : _bd(isDark),
        width: isSelected ? 1.5 : 1,
      ),
    ),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? _violetLight : _tp(isDark),
            ),
          ),
        ),
        if (isSelected)
          const Icon(Icons.check_circle_rounded, color: _violetLight, size: 20),
      ],
    ),
  );
}

class _Divider extends StatelessWidget {
  final bool isDark;
  const _Divider({required this.isDark});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    child: Divider(height: 1, color: _bd(isDark)),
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
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: _tp(isDark),
        ),
      ),
    ],
  );
}
