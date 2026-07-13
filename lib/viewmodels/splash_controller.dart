import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/routes/app_routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    checkLogin();
  }

  void checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));

    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

    User? user = FirebaseAuth.instance.currentUser;

    if (!seenOnboarding) {
      Get.offAllNamed(AppRoutes.onboarding1);
    } else if (user != null) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
