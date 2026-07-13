import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  // ── Storage keys ─────────────────────────────────────────
  static const String _kNotifications = 'notifications';
  static const String _kLanguage = 'language';

  final GetStorage _box = GetStorage();

  // ── Reactive state ────────────────────────────────────────
  final RxBool notifications = true.obs;
  final RxString selectedLanguage = 'English'.obs;

  @override
  void onInit() {
    super.onInit();

    // Restore saved values
    notifications.value = _box.read<bool>(_kNotifications) ?? true;
    selectedLanguage.value = _box.read<String>(_kLanguage) ?? 'English';

    // Apply saved language immediately on cold start
    _applyLocale(selectedLanguage.value);
  }

  // ── Toggle notifications (same signature as original) ────
  void toggleNotifications(bool value) {
    notifications.value = value;
    _box.write(_kNotifications, value);
  }

  // ── Change language (same signature as original) ─────────
  // Accepts: 'English' | 'Urdu'
  void changeLanguage(String lang) {
    selectedLanguage.value = lang;
    _box.write(_kLanguage, lang);
    _applyLocale(lang);
  }

  // ── Internal: switch GetX locale ─────────────────────────
  void _applyLocale(String lang) {
    if (lang == 'Urdu') {
      Get.updateLocale(const Locale('ur', 'PK'));
    } else {
      // Default: English
      Get.updateLocale(const Locale('en', 'US'));
    }
  }
}
