import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/auth_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Social Media Login'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is AuthAuthenticated) {
            // الانتقال إلى صفحة الإعدادات بعد تسجيل الدخول بنجاح
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushReplacementNamed(context, '/settings');
            });
          }
        },
        builder: (context, state) {
          return Container(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // شعار التطبيق
                _buildAppLogo(),
                const SizedBox(height: 40),
                
                // رسالة ترحيبية
                _buildWelcomeText(),
                const SizedBox(height: 40),
                
                // أزرار تسجيل الدخول
                if (state is! AuthLoading) _buildLoginButtons(context),
                
                // مؤشر التحميل
                if (state is AuthLoading) _buildLoadingIndicator(),
                
                // معلومات إضافية
                const SizedBox(height: 30),
                _buildPrivacyInfo(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAppLogo() {
    return const Column(
      children: [
        Icon(
          Icons.lock_open,
          size: 80,
          color: Colors.blue,
        ),
        SizedBox(height: 16),
        Text(
          'Secure Login',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }

  Widget _buildWelcomeText() {
    return const Text(
      'Sign in to continue to the app',
      style: TextStyle(
        fontSize: 16,
        color: Colors.grey,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildLoginButtons(BuildContext context) {
    return Column(
      children: [
        // زر Facebook
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.facebook, color: Colors.white),
            label: const Text(
              'Continue with Facebook',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              context.read<AuthCubit>().signInWithFacebook();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1877F2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // زر Google
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            icon: Image.asset(
              'assets/images/google.png',
              height: 24,
              width: 24,
            ),
            label: const Text(
              'Continue with Google',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            onPressed: () {
              context.read<AuthCubit>().signInWithGoogle();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingIndicator() {
    return const Column(
      children: [
        CircularProgressIndicator(),
        SizedBox(height: 16),
        Text(
          'Signing in...',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildPrivacyInfo() {
    return const Text(
      'Your privacy is important to us. We only use your information to provide a better experience.',
      style: TextStyle(
        fontSize: 12,
        color: Colors.grey,
      ),
      textAlign: TextAlign.center,
    );
  }
}