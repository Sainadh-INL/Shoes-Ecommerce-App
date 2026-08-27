import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:shoes_app/features/authentication/presentation/screens/signin_screen.dart';
import 'package:shoes_app/features/authentication/presentation/widgets/back_button.dart';
import 'package:shoes_app/features/authentication/presentation/widgets/custom_text_field.dart';
import 'package:shoes_app/features/authentication/presentation/widgets/google_signin_button.dart';
import 'package:shoes_app/features/authentication/services/auth_service.dart';
import 'package:shoes_app/features/home/screens/home_screen.dart';
import 'package:shoes_app/features/onboardings/presentation/widgets/onboarding_button.dart';

import '../../../home/screens/main_navigation_screen.dart';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController =
  TextEditingController(text: 'eve.holt@reqres.in');
  final _passwordController = TextEditingController(text: 'pistol');
  bool _obscure = true;
  bool _loading = false;

  Future<void> _handleSignUp() async {
    setState(() => _loading = true);

    final result = await AuthService.register(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    setState(() => _loading = false);
    if (!mounted) return;

    if (result['success']) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
            (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'])),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BackButtonCircle(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const SignInScreen()),
                  );
                },
              ),
              const SizedBox(height: 32),
              const Center(
                child: Column(
                  children: [
                    Text(
                      'Create Account',
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Let's Create Account Together",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              CustomTextField(
                label: 'Your Name',
                hint: 'Enter your name',
                controller: _nameController,
              ),
              const SizedBox(height: 30),
              CustomTextField(
                label: 'Email Address',
                hint: 'Enter your email',
                controller: _emailController,
              ),
              const SizedBox(height: 30),
              CustomTextField(
                label: 'Password',
                hint: 'Enter your password',
                controller: _passwordController,
                isPassword: true,
                obscureText: _obscure,
                onToggleObscure: () => setState(() => _obscure = !_obscure),
              ),
              const SizedBox(height: 30),
              /// SignIn Button
              SizedBox(
                width: double.infinity,
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : PrimaryButton(
                  label: 'Sign In',
                  onPressed: _handleSignUp,
                ),
              ),
              const SizedBox(height: 30),
              GoogleSignInButton(onPressed: () {}),
              const SizedBox(height: 36),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: 'Already Have An Account? ',
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                    children: [
                      TextSpan(
                        text: 'Sign In',
                        style: const TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}