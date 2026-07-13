import 'package:get/get.dart';
import 'package:mindcare_chatbot/views/emotion_detector/emotion_detector_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/chat_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/emergency/emergency_support_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/mood_tracker/mood_tracker_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/motivational_quote_screens/motivational_quote_main_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/profile_screens/change_password_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/profile_screens/edit_profile_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/profile_screens/manage_data_permissions.dart';
import 'package:mindcare_chatbot/views/main_screens/profile_screens/privacy_security_screeen.dart';
import 'package:mindcare_chatbot/views/main_screens/profile_screens/settings_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/profile_screens/view_profile_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/resources/resource_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/wellness_activities_screens/wellness_main_screen.dart';

import '../views/splash_screen/splash_screen.dart';

import '../views/onboarding_screens/onboarding_screen1.dart';
import '../views/onboarding_screens/onboarding_screen2.dart';
import '../views/onboarding_screens/onboarding_screen3.dart';
import '../views/onboarding_screens/onboarding_screen4.dart';

import '../views/login_screens/login_screen.dart';
import '../views/login_screens/signup_screen.dart';
import '../views/login_screens/forgot_screen.dart';

import '../views/home_screen.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),

    GetPage(name: AppRoutes.onboarding1, page: () => const OnboardingScreen1()),

    GetPage(name: AppRoutes.onboarding2, page: () => const OnboardingScreen2()),

    GetPage(name: AppRoutes.onboarding3, page: () => const OnboardingScreen3()),

    GetPage(name: AppRoutes.onboarding4, page: () => const OnboardingScreen4()),

    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),

    GetPage(name: AppRoutes.signup, page: () => const SignupScreen()),

    GetPage(name: AppRoutes.forgot, page: () => const ForgotScreen()),

    GetPage(name: AppRoutes.home, page: () => HomeScreen()),

    GetPage(name: AppRoutes.viewProfile, page: () => ViewProfileScreen()),

    GetPage(name: AppRoutes.editProfile, page: () => EditProfileScreen()),

    GetPage(name: AppRoutes.settings, page: () => SettingsScreen()),

    GetPage(name: AppRoutes.privacy, page: () => PrivacySecurityScreeen()),

    GetPage(name: AppRoutes.changePassword, page: () => ChangePasswordScreen()),

    GetPage(
      name: AppRoutes.manageData,
      page: () => ManageDataPermissionsScreen(),
    ),

    GetPage(name: AppRoutes.chat, page: () => ChatScreen()),

    GetPage(name: AppRoutes.mood, page: () => MoodTracker()),

    GetPage(name: AppRoutes.wellness, page: () => WellnessMainScreen()),

    GetPage(name: AppRoutes.quotes, page: () => MotivationalQuoteMainScreen()),
    GetPage(name: AppRoutes.resources, page: () => ResourcesScreen()),
    GetPage(name: AppRoutes.emergency, page: () => EmergencySupportScreen()),
    GetPage(
      name: AppRoutes.emotionDetector,
      page: () => MoodDetectorScreen(),
      transition: Transition.fadeIn,
    ),
  ];
}
