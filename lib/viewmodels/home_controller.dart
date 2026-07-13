import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'dart:async';

class HomeController extends GetxController {
  var userName = ''.obs;
  var isNewUser = false.obs;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
    _quoteTimer = Timer.periodic(
      const Duration(minutes: 30),
      (_) => _pickRandomQuote(),
    );
    _pickRandomQuote();
  }

  Future<void> loadUserData() async {
    try {
      final User? user = _auth.currentUser;

      if (user == null) return;

      // Guest user
      if (user.isAnonymous) {
        userName.value = 'Guest';
        isNewUser.value = false;
        return;
      }

      // Firestore se data fetch karo
      final doc = await _firestore.collection('users').doc(user.uid).get();

      if (doc.exists) {
        final data = doc.data()!;

        // Name set karo
        userName.value = data['name'] ?? user.displayName ?? 'Friend';

        // ✅ FIX: New user detect karne ka better tarika
        // Firebase Auth metadata use karo — yeh hamesha available hota hai
        // createdAt Timestamp pe depend mat karo kyunki serverTimestamp()
        // pehli baar null aa sakta hai
        final metadata = user.metadata;
        final creationTime = metadata.creationTime;
        final lastSignInTime = metadata.lastSignInTime;

        if (creationTime != null && lastSignInTime != null) {
          final diff = lastSignInTime.difference(creationTime).inMinutes;
          // Agar pehli baar sign in aur creation same time ke aas paas hai
          isNewUser.value = diff < 2;
        } else {
          isNewUser.value = false;
        }
      } else {
        // Doc exist nahi — definitely naya user
        userName.value = user.displayName ?? 'Friend';
        isNewUser.value = true;
      }
    } catch (e) {
      userName.value = 'Friend';
      isNewUser.value = false;
      print('HomeController error: $e');
    }
  }

  // ✅ AppBar mein yeh use hoga
  String get welcomeMessage {
    if (isNewUser.value) {
      return 'Welcome, ${userName.value}! 👋';
    } else {
      return 'Welcome back, ${userName.value}! 😊';
    }
  }

  void logout() {
    _auth.signOut();
  }

  // ─── NEW: Quote rotation ─────────────────────────────
  final List<String> _quotes = [
    "Believe you can and you're halfway there.",
    "The only way to do great work is to love what you do.",
    "Keep your face always toward the sunshine—and shadows will fall behind you.",
    "You are enough just as you are.",
    "Do what you can, with what you have, where you are.",
    "Happiness is not by chance, but by choice.",
    "Your present circumstances don't determine where you can go; they merely determine where you start.",
    "It does not matter how slowly you go as long as you do not stop.",
    "The mind is everything. What you think you become.",
    "Start where you are. Use what you have. Do what you can.",
  ];

  final RxString currentQuote = "".obs;
  late Timer _quoteTimer;

  // ─── NEW: Dynamic greeting key ───────────────────────
  String get greetingKey {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'good_morning';
    if (hour < 17) return 'good_afternoon';
    if (hour < 20) return 'good_evening';
    return 'good_night';
  }

  // ─── Pick random quote ──────────────────────────────
  void _pickRandomQuote() {
    final randomIndex = DateTime.now().millisecondsSinceEpoch % _quotes.length;
    currentQuote.value = _quotes[randomIndex];
  }

  // ─── Clean up timer ─────────────────────────────────
  @override
  void onClose() {
    _quoteTimer.cancel();
    super.onClose();
  }
}
