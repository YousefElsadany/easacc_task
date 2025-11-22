import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FacebookAuth _facebookAuth = FacebookAuth.instance;

  Stream<User?> get user => _auth.authStateChanges();

  // Google Sign In
  Future<User?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = 
          await googleUser.authentication;
      
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = 
          await _auth.signInWithCredential(credential);
      
      return userCredential.user;
    } catch (e) {
      log('Google sign in error: $e');
      return null;
    }
  }

  // Facebook Sign In مع flutter_facebook_auth
  Future<User?> signInWithFacebook() async {
    try {
      // تسجيل الدخول مع Facebook
      final LoginResult result = await _facebookAuth.login(
        permissions: ['email', 'public_profile'],
      );

      // التحقق من حالة التسجيل
      if (result.status == LoginStatus.success) {
        // الحصول على token
        final AccessToken accessToken = result.accessToken!;
        
        // إنشاء credential لـ Firebase
        final AuthCredential credential = 
            FacebookAuthProvider.credential(accessToken.tokenString);
        
        // تسجيل الدخول إلى Firebase
        final UserCredential userCredential = 
            await _auth.signInWithCredential(credential);
        
        // الحصول على بيانات المستخدم من Facebook
        final userData = await _facebookAuth.getUserData();
        log('Facebook user data: $userData');
        
        return userCredential.user;
      } else if (result.status == LoginStatus.cancelled) {
        log('Facebook login cancelled');
        return null;
      } else {
        log('Facebook login failed: ${result.status}');
        return null;
      }
    } catch (e) {
      log('Facebook sign in error: $e');
      return null;
    }
  }

  // الحصول على بيانات مستخدم Facebook
  Future<Map<String, dynamic>?> getFacebookUserData() async {
    try {
      final userData = await _facebookAuth.getUserData();
      return userData;
    } catch (e) {
      log('Error getting Facebook user data: $e');
      return null;
    }
  }

  // التحقق من حالة تسجيل الدخول في Facebook
  Future<bool> isFacebookLoggedIn() async {
    final accessToken = await _facebookAuth.accessToken;
    return accessToken != null;
  }

  // تسجيل الخروج
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _facebookAuth.logOut();
      await _auth.signOut();
    } catch (e) {
      log('Sign out error: $e');
    }
  }

  // إلغاء ربط حساب Facebook
  Future<void> disconnectFacebook() async {
    try {
      await _facebookAuth.logOut();
    } catch (e) {
      log('Facebook disconnect error: $e');
    }
  }
}