import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  // ── Storage key ──────────────────────────────────────────
  static const String _kTheme = 'isDarkMode';

  final GetStorage _box = GetStorage();

  // ── Reactive state (default: dark = true) ────────────────
  // The app design is dark by default. The user can switch
  // to light mode from Settings.
  final RxBool isDarkMode = true.obs;

  @override
  void onInit() {
    super.onInit();
    // Load saved preference; fall back to true (dark)
    isDarkMode.value = _box.read<bool>(_kTheme) ?? true;
    // Apply immediately so theme is correct on cold start
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  // ── Called by the Settings screen Switch ─────────────────
  // Signature kept identical to original: void toggleTheme(bool value)
  void toggleTheme(bool value) {
    isDarkMode.value = value;
    _box.write(_kTheme, value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
