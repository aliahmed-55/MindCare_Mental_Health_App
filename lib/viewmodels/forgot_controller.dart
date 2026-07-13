import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/services/auth_services.dart';

class ForgetController extends GetxController {
  final emailController = TextEditingController();
  final AuthService _authService = AuthService();

  var isLoading = false.obs;

  void resetPassword() async {
    String email = emailController.text.trim();

    if (email.isEmpty) {
      Get.snackbar("Error", "Please enter your email");
      return;
    }

    if (!GetUtils.isEmail(email)) {
      Get.snackbar("Error", "Please enter a valid email");
      return;
    }

    try {
      isLoading.value = true;

      await _authService.resetPassword(email);

      isLoading.value = false;

      Get.snackbar(
        "Success",
        "Password reset link sent to $email",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      isLoading.value = false;

      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
