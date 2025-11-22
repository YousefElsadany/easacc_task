import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../data/services/auth_service.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;

  AuthCubit() : _authService = AuthService(), super(AuthInitial()) {
    _authService.user.listen((user) {
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        emit(AuthUnAuthenticated());
      }
    });
  }

  Future<void> signInWithGoogle() async {
    emit(AuthLoading());
    try {
      final user = await _authService.signInWithGoogle();
      if (user == null) {
        emit(const AuthError('Google sign in failed'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signInWithFacebook() async {
    emit(AuthLoading());
    try {
      final user = await _authService.signInWithFacebook();
      if (user == null) {
        emit(const AuthError('Facebook sign in failed'));
      } else {
        // الحصول على بيانات المستخدم الإضافية من Facebook
        final userData = await _authService.getFacebookUserData();
        print('Facebook User Data: $userData');
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signOut() async {
    emit(AuthLoading());
    try {
      await _authService.signOut();
      emit(AuthUnAuthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> checkFacebookLoginStatus() async {
    try {
      final isLoggedIn = await _authService.isFacebookLoggedIn();
      print('Facebook login status: $isLoggedIn');
    } catch (e) {
      print('Error checking Facebook status: $e');
    }
  }

  // الحصول على بيانات المستخدم الحالي
  User? get currentUser {
    if (state is AuthAuthenticated) {
      return (state as AuthAuthenticated).user;
    }
    return null;
  }
}