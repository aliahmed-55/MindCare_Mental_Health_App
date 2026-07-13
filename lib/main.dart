import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/viewmodels/theme_controller.dart';
import 'package:mindcare_chatbot/viewmodels/setting_controller.dart';
import 'package:mindcare_chatbot/viewmodels/view_profile_controller.dart';
import 'package:mindcare_chatbot/firebase_options.dart';
import 'package:mindcare_chatbot/routes/app_pages.dart';
import 'package:mindcare_chatbot/routes/app_routes.dart';
import 'package:mindcare_chatbot/theme/app_theme.dart';
import 'package:mindcare_chatbot/translations/app_translations.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  // ── Firebase ─────────────────────────────────────────────
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ── GetStorage (must be before any controller that uses it) ─
  await GetStorage.init();

  // ── Global controllers ────────────────────────────────────
  Get.put(MoodController());
  Get.put(ProfileController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ThemeController and SettingsController are initialised here
    // so they are available app-wide before any screen renders.
    final ThemeController themeCtrl = Get.put(ThemeController());
    final SettingsController settingsCtrl = Get.put(SettingsController());

    return Obx(
      () => GetMaterialApp(
        title: 'MindCare',
        debugShowCheckedModeBanner: false,

        // ── Routes (unchanged) ─────────────────────────────
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,

        // ── Translations ───────────────────────────────────
        translations: AppTranslations(),
        // On first launch use device locale; SettingsController
        // will call Get.updateLocale() if the user changed it.
        locale: const Locale('en', 'US'),
        fallbackLocale: const Locale('en', 'US'),

        // ── Theme ──────────────────────────────────────────
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeCtrl.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,
      ),
    );
  }
}
