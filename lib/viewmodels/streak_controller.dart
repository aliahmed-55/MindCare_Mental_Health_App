import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class StreakController extends GetxController {
  var currentStreak = 0.obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    updateStreak();
  }

  Future<void> updateStreak() async {
    try {
      final user = _auth.currentUser;

      // Guest user ka streak nahi hoga
      if (user == null || user.isAnonymous) return;

      final docRef = _firestore.collection('users').doc(user.uid);
      final doc = await docRef.get();

      if (!doc.exists) return;

      final data = doc.data()!;
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final lastLoginTimestamp = data['lastLoginDate'] as Timestamp?;
      final savedStreak = data['streak'] as int? ?? 0;

      if (lastLoginTimestamp == null) {
        // Pehli baar login — streak start karo
        await docRef.update({
          'lastLoginDate': Timestamp.fromDate(today),
          'streak': 1,
        });
        currentStreak.value = 1;
        return;
      }

      final lastLogin = lastLoginTimestamp.toDate();
      final lastLoginDay = DateTime(
        lastLogin.year,
        lastLogin.month,
        lastLogin.day,
      );
      final diff = today.difference(lastLoginDay).inDays;

      if (diff == 0) {
        // Aaj pehle se login tha — streak same rahe
        currentStreak.value = savedStreak;
      } else if (diff == 1) {
        // Kal login kiya tha — streak +1
        final newStreak = savedStreak + 1;
        await docRef.update({
          'lastLoginDate': Timestamp.fromDate(today),
          'streak': newStreak,
        });
        currentStreak.value = newStreak;
      } else {
        // 1 din se zyada gap — streak reset
        await docRef.update({
          'lastLoginDate': Timestamp.fromDate(today),
          'streak': 1,
        });
        currentStreak.value = 1;
      }
    } catch (e) {
      print('StreakController error: $e');
      currentStreak.value = 0;
    }
  }
}
