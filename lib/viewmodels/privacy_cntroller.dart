import 'package:get/get.dart';

class PrivacyController extends GetxController {
  var loginAlerts = true.obs;

  void toggleLoginAlerts(bool value) {
    loginAlerts.value = value;
    Get.snackbar(
      "Login Alerts",
      value ? "Login Alerts Enabled" : "Login Alerts Disabled",
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
    );
  }
}
