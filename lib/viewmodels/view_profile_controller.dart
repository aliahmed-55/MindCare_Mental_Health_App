import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileUpdateResult {
  final bool success;
  final String message;

  ProfileUpdateResult({required this.success, required this.message});
}

class ProfileController extends GetxController {
  RxString name = ''.obs;
  RxString email = ''.obs;
  RxString joinedDate = ''.obs;
  RxString profileImageUrl = ''.obs;
  RxBool isLoading = false.obs;

  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final String cloudName = 'dd52bzs36';
  final String uploadPreset = 'mindcare_unsigned';

  bool get isGuest => auth.currentUser?.isAnonymous ?? true;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;

      final user = auth.currentUser;

      if (user == null || isGuest) {
        name.value = "Guest User";
        email.value = "Guest Mode";
        joinedDate.value = "-";
        profileImageUrl.value = "";
        return;
      }

      await user.reload();

      final refreshedUser = auth.currentUser;
      final uid = refreshedUser?.uid ?? user.uid;
      final authEmail = refreshedUser?.email ?? user.email ?? "";

      final docRef = firestore.collection("users").doc(uid);
      final doc = await docRef.get();

      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;

        final firestoreEmail = (data["email"] ?? "").toString();
        final pendingEmail = (data["pendingEmail"] ?? "").toString();

        name.value =
            (data["name"] ??
                    refreshedUser?.displayName ??
                    user.displayName ??
                    "User")
                .toString();

        if (pendingEmail.isNotEmpty && pendingEmail == authEmail) {
          email.value = authEmail;

          await docRef.set({
            "email": authEmail,
            "authEmail": authEmail,
            "pendingEmail": FieldValue.delete(),
            "updatedAt": FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        } else {
          email.value = firestoreEmail.isNotEmpty ? firestoreEmail : authEmail;
        }

        profileImageUrl.value =
            (data["profileImageUrl"] ??
                    refreshedUser?.photoURL ??
                    user.photoURL ??
                    "")
                .toString();

        final createdAt = data["createdAt"];

        if (createdAt is Timestamp) {
          final date = createdAt.toDate();
          joinedDate.value = "${date.day}-${date.month}-${date.year}";
        } else {
          joinedDate.value = "-";
        }
      } else {
        name.value = refreshedUser?.displayName ?? user.displayName ?? "User";
        email.value = authEmail;
        joinedDate.value = "-";
        profileImageUrl.value = refreshedUser?.photoURL ?? user.photoURL ?? "";

        await docRef.set({
          "name": name.value,
          "email": email.value,
          "authEmail": authEmail,
          "profileImageUrl": profileImageUrl.value,
          "createdAt": FieldValue.serverTimestamp(),
          "updatedAt": FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }
    } catch (e) {
      debugPrintProfileError("loadProfile", e);
    } finally {
      isLoading.value = false;
    }
  }

  void debugPrintProfileError(String method, Object error) {
    // Keep this method for debugging only.
    // You can remove print in final production build.
    // ignore: avoid_print
    print("ProfileController $method error: $error");
  }

  Future<String?> uploadImageToCloudinary(File imageFile) async {
    try {
      final url = Uri.parse(
        "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
      );

      final request = http.MultipartRequest("POST", url);

      request.fields["upload_preset"] = uploadPreset;
      request.fields["folder"] = "mindcare/profile_images";

      request.files.add(
        await http.MultipartFile.fromPath("file", imageFile.path),
      );

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(responseBody);
        return data["secure_url"]?.toString();
      }

      return null;
    } catch (e) {
      debugPrintProfileError("uploadImageToCloudinary", e);
      return null;
    }
  }

  Future<ProfileUpdateResult> updateProfile({
    required String newName,
    required String newEmail,
    required String currentPassword,
    required String newPassword,
    File? imageFile,
  }) async {
    try {
      if (isGuest) {
        return ProfileUpdateResult(
          success: false,
          message: "Please register to edit profile",
        );
      }

      final user = auth.currentUser;

      if (user == null) {
        return ProfileUpdateResult(success: false, message: "User not found");
      }

      await user.reload();

      final refreshedUser = auth.currentUser;

      if (refreshedUser == null) {
        return ProfileUpdateResult(
          success: false,
          message: "User session expired. Please login again",
        );
      }

      final cleanName = newName.trim();
      final cleanEmail = newEmail.trim();
      final cleanCurrentPassword = currentPassword.trim();
      final cleanNewPassword = newPassword.trim();

      final oldAuthEmail = refreshedUser.email?.trim() ?? "";
      final currentVisibleEmail = email.value.trim();

      if (cleanName.isEmpty || cleanEmail.isEmpty) {
        return ProfileUpdateResult(
          success: false,
          message: "Name and email are required",
        );
      }

      if (!GetUtils.isEmail(cleanEmail)) {
        return ProfileUpdateResult(
          success: false,
          message: "Please enter a valid email address",
        );
      }

      final bool profileEmailChanged = cleanEmail != currentVisibleEmail;
      final bool authEmailNeedsChange = cleanEmail != oldAuthEmail;
      final bool passwordChanged = cleanNewPassword.isNotEmpty;
      final bool needsReAuth = authEmailNeedsChange || passwordChanged;

      if (needsReAuth && oldAuthEmail.isEmpty) {
        return ProfileUpdateResult(
          success: false,
          message: "This account does not support password based update",
        );
      }

      if (needsReAuth && cleanCurrentPassword.isEmpty) {
        return ProfileUpdateResult(
          success: false,
          message: "Please enter your current password",
        );
      }

      if (passwordChanged && cleanNewPassword.length < 6) {
        return ProfileUpdateResult(
          success: false,
          message: "New password must be at least 6 characters",
        );
      }

      isLoading.value = true;

      if (needsReAuth) {
        final credential = EmailAuthProvider.credential(
          email: oldAuthEmail,
          password: cleanCurrentPassword,
        );

        await refreshedUser.reauthenticateWithCredential(credential);
      }

      String finalImageUrl = profileImageUrl.value;

      if (imageFile != null) {
        final uploadedUrl = await uploadImageToCloudinary(imageFile);

        if (uploadedUrl == null || uploadedUrl.isEmpty) {
          return ProfileUpdateResult(
            success: false,
            message: "Profile image upload failed",
          );
        }

        finalImageUrl = uploadedUrl;
      }

      await refreshedUser.updateDisplayName(cleanName);

      if (finalImageUrl.isNotEmpty) {
        await refreshedUser.updatePhotoURL(finalImageUrl);
      }

      if (passwordChanged) {
        await refreshedUser.updatePassword(cleanNewPassword);
      }

      bool emailVerificationSent = false;

      if (authEmailNeedsChange && profileEmailChanged) {
        await refreshedUser.verifyBeforeUpdateEmail(cleanEmail);
        emailVerificationSent = true;
      }

      await refreshedUser.reload();

      final latestUser = auth.currentUser;
      final uid = latestUser?.uid ?? refreshedUser.uid;
      final finalAuthEmail = latestUser?.email ?? oldAuthEmail;

      final Map<String, dynamic> updatedData = {
        "name": cleanName,
        "email": cleanEmail,
        "authEmail": finalAuthEmail,
        "profileImageUrl": finalImageUrl,
        "updatedAt": FieldValue.serverTimestamp(),
      };

      if (cleanEmail != finalAuthEmail) {
        updatedData["pendingEmail"] = cleanEmail;
      } else {
        updatedData["pendingEmail"] = FieldValue.delete();
      }

      await firestore
          .collection("users")
          .doc(uid)
          .set(updatedData, SetOptions(merge: true));

      name.value = cleanName;
      email.value = cleanEmail;
      profileImageUrl.value = finalImageUrl;

      if (emailVerificationSent && passwordChanged) {
        return ProfileUpdateResult(
          success: true,
          message:
              "Profile updated. Password changed. Verification link sent to new email",
        );
      }

      if (emailVerificationSent) {
        return ProfileUpdateResult(
          success: true,
          message: "Profile updated. Verification link sent to your new email",
        );
      }

      if (passwordChanged) {
        return ProfileUpdateResult(
          success: true,
          message: "Profile updated and password changed successfully",
        );
      }

      return ProfileUpdateResult(
        success: true,
        message: "Profile updated successfully",
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == "wrong-password" || e.code == "invalid-credential") {
        return ProfileUpdateResult(
          success: false,
          message: "Your current password is incorrect",
        );
      }

      if (e.code == "requires-recent-login") {
        return ProfileUpdateResult(
          success: false,
          message: "Please login again, then update your profile",
        );
      }

      if (e.code == "email-already-in-use") {
        return ProfileUpdateResult(
          success: false,
          message: "This email is already used by another account",
        );
      }

      if (e.code == "invalid-email") {
        return ProfileUpdateResult(
          success: false,
          message: "Please enter a valid email address",
        );
      }

      if (e.code == "weak-password") {
        return ProfileUpdateResult(
          success: false,
          message: "New password must be at least 6 characters",
        );
      }

      if (e.code == "too-many-requests") {
        return ProfileUpdateResult(
          success: false,
          message: "Too many attempts. Please try again later",
        );
      }

      return ProfileUpdateResult(
        success: false,
        message: e.message ?? "Failed to update profile",
      );
    } catch (e) {
      debugPrintProfileError("updateProfile", e);

      return ProfileUpdateResult(
        success: false,
        message: "Failed to update profile",
      );
    } finally {
      isLoading.value = false;
    }
  }
}
