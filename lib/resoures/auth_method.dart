import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthMethod {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Stream<User?> get getAuthChange => _auth.authStateChanges();

  bool _initialized = false;

  /// تهيئة GoogleSignIn مرة واحدة فقط
  Future<void> _initGoogleSignIn() async {
    if (!_initialized) {
      await _googleSignIn.initialize(
        serverClientId:
            "524798914320-9gm78ccbhn1m8v20nsobfkl5dbaref26.apps.googleusercontent.com",
      );
      _initialized = true;
    }
  }

  /// تسجيل الدخول باستخدام Google (Firebase)
  Future<void> signInWithGoogle() async {
    try {
      await _initGoogleSignIn();

      // فتح نافذة تسجيل الدخول (scopeHint ممكن تزود فيها email/profile)
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate(
        scopeHint: ['email'],
      );

      if (googleUser == null) {
        throw Exception("تم إلغاء تسجيل الدخول من قبل المستخدم");
      }

      // جلب الـ Tokens من Google
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // إنشاء Credential وربطه مع Firebase
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      UserCredential userCred = await _auth.signInWithCredential(credential);
      User? user = userCred.user;

      if (user != null) {
        // حفظ البيانات في Firestore
        await FirebaseFirestore.instance.collection("users").doc(user.uid).set(
          {
            "uid": user.uid,
            "name": user.displayName,
            "email": user.email,
            "photoUrl": user.photoURL,
            "createdAt": FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        ); // merge: true لو عايز تحدث بدل ما تكتب فوق القديم
      }
    } catch (e) {
      throw Exception("خطأ في تسجيل الدخول باستخدام Google: $e");
    }
  }

  /// تسجيل الخروج
  Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
  }

  /// الحصول على المستخدم الحالي
  User? get user => _auth.currentUser;
}
