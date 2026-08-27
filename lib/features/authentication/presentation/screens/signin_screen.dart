import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shoes_app/features/authentication/presentation/screens/forgot_password_screen.dart';
import 'package:shoes_app/features/authentication/presentation/screens/signup_screen.dart';
import 'package:shoes_app/features/authentication/presentation/widgets/back_button.dart';
import 'package:shoes_app/features/authentication/presentation/widgets/custom_text_field.dart';
import 'package:shoes_app/features/authentication/presentation/widgets/google_signin_button.dart';
import 'package:shoes_app/features/authentication/services/auth_service.dart';
import 'package:shoes_app/features/home/screens/home_screen.dart';
import 'package:shoes_app/features/onboardings/presentation/widgets/onboarding_button.dart';

import '../../../home/screens/main_navigation_screen.dart';


class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController =
  TextEditingController(text: 'eve.holt@reqres.in'); // prefilled for testing
  final _passwordController = TextEditingController(text: 'cityslicka');
  bool _obscure = true;
  bool _loading = false;

  Future<void> _handleSignIn() async {
    setState(() => _loading = true);

    final result = await AuthService.login(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    setState(() => _loading = false);

    if (!mounted) return;

    if (result['success']) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
            (route) => false, // clears entire back stack (onboarding + auth screens)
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
      //backgroundColor: Colors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackButtonCircle(),
              const SizedBox(height: 32),
              Center(
                child: Column(
                  children: [
                    // Heading
                    Text(
                      'Hello Again!',
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                      )
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Welcome Back You've Been Missed!",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              /// TextField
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
              const SizedBox(height: 2),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ForgotPasswordScreen(),
                      ),
                    );
                  },
                  child:  Text(
                    'Recovery Password',
                    style: GoogleFonts.inter(
                      fontSize: 13,fontWeight: FontWeight.w400,
                      color: Color(0xFF707B81),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              /// SignIn Button
              SizedBox(
                width: double.infinity,
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : PrimaryButton(
                  label: 'Sign In',
                  onPressed: _handleSignIn,
                ),
              ),
              const SizedBox(height: 30),
              /// Google Sign-in Button
              GoogleSignInButton(onPressed: () {}),
              const SizedBox(height: 118),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Don't Have An Account? ",
                    style: GoogleFonts.inter(fontSize: 12,fontWeight: FontWeight.w400,color: Color(0xFF707B81)),
                    children: [
                      TextSpan(
                        text: 'Sign Up For Free',
                        style: GoogleFonts.inter(fontSize: 12,fontWeight: FontWeight.w500,color: Color(0xFF1A2530)),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SignUpScreen(),
                              ),
                            );
                          },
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