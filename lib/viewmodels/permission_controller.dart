import 'package:get/get.dart';
import 'package:flutter/material.dart';

class PermissionController extends GetxController {
  // 🔹 Reactive variables
  var cameraAccess = true.obs;
  var storageAccess = true.obs;
  var microphoneAccess = false.obs;

  // 🔹 Toggle methods
  void toggleCamera(bool value) {
    cameraAccess.value = value;

    Get.snackbar(
      "Camera Access",
      value ? "Camera Enabled" : "Camera Disabled",
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
    );
  }

  void toggleStorage(bool value) {
    storageAccess.value = value;

    Get.snackbar(
      "Storage Access",
      value ? "Storage Enabled" : "Storage Disabled",
    );
  }

  void toggleMicrophone(bool value) {
    microphoneAccess.value = value;

    Get.snackbar(
      "Microphone Access",
      value ? "Microphone Enabled" : "Microphone Disabled",
    );
  }

  // 🔹 Clear chat logic
  void clearChatHistory() {
    Get.back(); // dialog close

    Get.snackbar(
      "Success",
      "Chat cleared",
      backgroundColor: Get.isDarkMode ? Colors.grey[900] : Colors.white,
      colorText: Get.isDarkMode ? Colors.white : Colors.black,
    );
  }
}
