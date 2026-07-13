import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  var isLoading = false.obs;

  void changePassword(
    String currentPassword,
    String newPassword,
    String confirmPassword,
  ) async {
    // 🔹 Validation
    if (currentPassword.isEmpty ||
        newPassword.isEmpty ||
        confirmPassword.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }

    if (newPassword != confirmPassword) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    if (newPassword.length < 6) {
      Get.snackbar("Error", "Password must be at least 6 characters");
      return;
    }

    // 🔹 Start loading
    isLoading.value = true;

    await Future.delayed(Duration(seconds: 2)); // fake API

    isLoading.value = false;

    Get.snackbar("Success", "Password Updated Successfully");

    Get.back(); // go back after success
  }
}
