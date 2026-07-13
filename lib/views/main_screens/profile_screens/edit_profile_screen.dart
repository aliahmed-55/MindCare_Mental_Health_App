import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mindcare_chatbot/viewmodels/view_profile_controller.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final ProfileController controller = Get.find<ProfileController>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();

  bool _showCurrentPassword = false;
  bool _showNewPassword = false;

  File? selectedImage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await controller.loadProfile();
      if (!mounted) return;
      nameController.text = controller.name.value;
      emailController.text = controller.email.value;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    currentPasswordController.dispose();
    newPasswordController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );
    if (pickedImage != null) {
      setState(() => selectedImage = File(pickedImage.path));
    }
  }

  void showLocalSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? Colors.redAccent : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget buildProfileImagePicker(double avatarR) {
    return Obx(() {
      final imageUrl = controller.profileImageUrl.value.trim();
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return Column(
        children: [
          GestureDetector(
            onTap: controller.isLoading.value ? null : pickImage,
            child: Container(
              width: avatarR * 2,
              height: avatarR * 2,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: selectedImage == null && imageUrl.isEmpty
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
                child: selectedImage != null
                    ? Image.file(
                        selectedImage!,
                        width: avatarR * 2,
                        height: avatarR * 2,
                        fit: BoxFit.cover,
                      )
                    : imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        width: avatarR * 2,
                        height: avatarR * 2,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [_accentBlue, _violet],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Icon(
                            Icons.person_outline_rounded,
                            color: Colors.white,
                            size: avatarR,
                          ),
                        ),
                      )
                    : Icon(
                        Icons.person_outline_rounded,
                        color: Colors.white,
                        size: avatarR,
                      ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Tap to change profile photo",
            style: TextStyle(fontSize: 12, color: _ts(isDark)),
          ),
        ],
      );
    });
  }

  Future<void> saveProfile() async {
    final result = await controller.updateProfile(
      newName: nameController.text,
      newEmail: emailController.text,
      currentPassword: currentPasswordController.text,
      newPassword: newPasswordController.text,
      imageFile: selectedImage,
    );
    if (!mounted) return;
    showLocalSnackBar(result.message, isError: !result.success);
    if (result.success) {
      await Future.delayed(const Duration(milliseconds: 900));
      if (mounted) Get.back();
    }
  }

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
        title: 'edit_profile'.tr,
        subtitle: 'update_info'.tr,
        iconAsset: 'assets/images/user-avatar.png',
        gradColors: [_accentBlue, _violet],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              color: _bc(isDark),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _bd(isDark)),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                buildProfileImagePicker(avatarR),
                const SizedBox(height: 20),

                _ProfileField(
                  label: 'name_label'.tr,
                  controller: nameController,
                  icon: Icons.person_outline_rounded,
                  accentColor: _accentBlue,
                  isDark: isDark,
                ),
                const SizedBox(height: 12),

                _ProfileField(
                  label: 'email_label'.tr,
                  controller: emailController,
                  icon: Icons.email_outlined,
                  accentColor: _violetLight,
                  keyboardType: TextInputType.emailAddress,
                  isDark: isDark,
                ),
                const SizedBox(height: 12),

                _ProfileField(
                  label: 'Current Password',
                  controller: currentPasswordController,
                  icon: Icons.lock_outline_rounded,
                  accentColor: _accentGreen,
                  isDark: isDark,
                  obscureText: !_showCurrentPassword,
                  isVisible: _showCurrentPassword,
                  onToggleVisibility: () {
                    setState(
                      () => _showCurrentPassword = !_showCurrentPassword,
                    );
                  },
                ),
                const SizedBox(height: 12),

                _ProfileField(
                  label: 'New Password',
                  controller: newPasswordController,
                  icon: Icons.lock_reset_rounded,
                  accentColor: _accentAmber,
                  isDark: isDark,
                  obscureText: !_showNewPassword,
                  isVisible: _showNewPassword,
                  onToggleVisibility: () {
                    setState(() => _showNewPassword = !_showNewPassword);
                  },
                ),
                const SizedBox(height: 8),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Current password is required only when changing email or password.",
                    style: TextStyle(color: _ts(isDark), fontSize: 11),
                  ),
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: Obx(
                        () => OutlinedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : () => Get.back(),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            side: BorderSide(color: _bd(isDark)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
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
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      flex: 2,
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
                              color: _violet.withOpacity(0.35),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Obx(
                          () => ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              disabledBackgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            onPressed: controller.isLoading.value
                                ? null
                                : saveProfile,
                            child: controller.isLoading.value
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    'save_changes'.tr,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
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
        ),
      ),
    );
  }
}

// ─── Constants ───────────────────────────────────────────────────────────────

const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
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
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;

// ─── AppBar ──────────────────────────────────────────────────────────────────

PreferredSizeWidget _sharedAppBar({
  required BuildContext context,
  required bool isDark,
  required String title,
  required String subtitle,
  required String iconAsset,
  required List<Color> gradColors,
}) {
  final bg = isDark ? const Color(0xFF111827) : Colors.white;
  final txtP = isDark ? const Color(0xFFF0F4FF) : const Color(0xFF1E1B4B);
  final txtS = isDark ? const Color(0xFF8B9CC8) : const Color(0xFF6B7280);
  final bdr = isDark
      ? const Color(0x22FFFFFF)
      : const Color(0xFFDDD6FE).withOpacity(0.6);

  return AppBar(
    backgroundColor: bg,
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

// ─── Profile Field ────────────────────────────────────────────────────────────

class _ProfileField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final Color accentColor;
  final bool obscureText;
  final bool isVisible;
  final VoidCallback? onToggleVisibility;
  final TextInputType keyboardType;
  final bool isDark;

  const _ProfileField({
    required this.label,
    required this.controller,
    required this.icon,
    required this.accentColor,
    required this.isDark,
    this.obscureText = false,
    this.isVisible = false,
    this.onToggleVisibility,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    final txtP = isDark ? const Color(0xFFF0F4FF) : const Color(0xFF1E1B4B);
    final txtM = isDark ? const Color(0xFF4B5A7A) : const Color(0xFF9CA3AF);

    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: TextStyle(color: txtP, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: accentColor, fontSize: 13),
        prefixIcon: Icon(icon, color: accentColor, size: 20),
        suffixIcon: onToggleVisibility != null
            ? GestureDetector(
                onTap: onToggleVisibility,
                child: Icon(
                  isVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: txtM,
                  size: 18,
                ),
              )
            : null,
        filled: true,
        fillColor: accentColor.withOpacity(0.06),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 14,
        ),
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
}
