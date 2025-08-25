import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthMethod {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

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
  Future<UserCredential> signInWithGoogle() async {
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
        //accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      return await _auth.signInWithCredential(credential);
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
  User? get currentUser => _auth.currentUser;
}
