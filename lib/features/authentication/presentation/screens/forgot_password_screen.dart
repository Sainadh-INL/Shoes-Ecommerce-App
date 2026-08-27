import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shoes_app/features/authentication/presentation/screens/signin_screen.dart';
import 'package:shoes_app/features/authentication/presentation/widgets/back_button.dart';
import 'package:shoes_app/features/authentication/presentation/widgets/custom_text_field.dart';
import 'package:shoes_app/features/onboardings/presentation/widgets/onboarding_button.dart';


class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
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
              Center(
                child: Column(
                  children: [
                    Text(
                      'Recovery Password',
                      style: GoogleFonts.inter(fontSize: 16,fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Please Enter Your Email Address To Receive a Verification Code',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(fontSize: 13,fontWeight: FontWeight.w400,color: Colors.grey),
                     ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              CustomTextField(
                label: 'Email Address',
                hint: 'Enter your email',
                controller: _emailController,
              ),
              const SizedBox(height: 40),
              PrimaryButton(
                label: 'Continue',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Verification code sent (dummy)'),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}