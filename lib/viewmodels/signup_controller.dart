import 'package:get/get.dart';

import 'package:mindcare_chatbot/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/services/auth_services.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthService _authService = AuthService();
  var isLoading = false.obs;

  void clearFields() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
  }

  void signup() async {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }

    try {
      isLoading.value = true;

      final user = await _authService.signup(name, email, password);

      isLoading.value = false;

      if (user != null) {
        Get.snackbar("Success", "Account Created Successfully");
        clearFields();
        Get.offAllNamed(AppRoutes.home);
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Signup Failed", e.toString());
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
