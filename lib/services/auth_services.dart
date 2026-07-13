import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/viewmodels/wellness_controller.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<User?> login(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user;
  }

  Future<User?> signup(String name, String email, String password) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;

      if (user != null) {
        await user.updateDisplayName(name);

        await _firestore.collection('users').doc(user.uid).set({
          "name": name,
          "email": email,
          "createdAt": FieldValue.serverTimestamp(),
          "streak": 0,
          "lastLoginDate": null,
        });
      }

      return user;
    } catch (e) {
      throw e;
    }
  }

  Future<User?> signInAsGuest() async {
    try {
      UserCredential userCredential = await _auth.signInAnonymously();
      return userCredential.user;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future logout() async {
    // ✅ WellnessController destroy karo logout pe
    // Agla login pe fresh instance banega — naye uid ke saath
    if (Get.isRegistered<WellnessController>()) {
      Get.delete<WellnessController>(force: true);
    }

    await _auth.signOut();
  }
}
