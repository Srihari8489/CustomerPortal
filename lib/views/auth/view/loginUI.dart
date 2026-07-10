// ignore_for_file: file_names
import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/core/security/biometric_service.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_password_field.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_text_field.dart';
import 'package:customerportal/views/auth/controller/login_provider.dart';
import 'package:customerportal/views/auth/view/signup_register_ui.dart';
import 'package:customerportal/views/forgotpassword/view/forgot_password_ui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Loginui extends StatefulWidget {
  const Loginui({super.key});

  @override
  State<Loginui> createState() => _LoginuiState();
}

class _LoginuiState extends State<Loginui> {
  final _formKey = GlobalKey<FormState>();

  final biometricService = BiometricService();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  bool rememberMe = false;

  void authenticateUser() async {
    final isAvailable = await biometricService.isBiometricAvailable();

    if (!isAvailable) {
      print("Biometric not available");
      return;
    }

    final success = await biometricService.authenticate();

    if (success) {
      print("✅ Auth success");
      // Navigate to home screen
    } else {
      print("❌ Auth failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // 🔥 LEFT ALIGN
            children: [
              /// Top Blur Image
              Image.asset(
                'assets/images/login_blur.png',
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              // const SizedBox(height: 24),

              /// App Logo
              Center(
                child: Image.asset(
                  'assets/images/app_logo.png',
                  width: 180,
                  height: 50,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 32),

              /// Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Log in to your\nAccount',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),

              const SizedBox(height: 8),

              /// Subtitle
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Enter your username and password to log in',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),

              const SizedBox(height: 28),

              /// Email Field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppTextField(
                  controller: emailCtrl,
                  hint: 'User Name',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Username is required' : null,
                ),
              ),
              const SizedBox(height: 12),

              /// Password Field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppPasswordField(
                  controller: passwordCtrl,
                  hint: 'Password',
                ),
              ),

              /// Remember Me + Forgot
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Checkbox(
                      value: rememberMe,
                      onChanged: (val) {
                        setState(() => rememberMe = val ?? false);
                      },
                    ),
                    const Text(
                      'Remember me',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ForgotPasswordUi(),
                          ),
                        );
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(color: AppColors.btn1),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32),
              // Center(
              //   child: IconButton(
              //     icon: const Icon(Icons.fingerprint, size: 36),
              //     onPressed: () async {
              //       await biometricService.authenticate();
              //     },
              //   ),
              // ),

              /// Login Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppPrimaryButton(
                  title: 'Log In',
                  onTap: () async {
                    if (!_formKey.currentState!.validate()) return;
                    final provider = context.read<LoginProvider>();

                    // 🔹 Step 1: Password login
                    final success = await provider.login(
                      username: emailCtrl.text.trim(),
                      password: passwordCtrl.text.trim(),
                    );

                    if (!mounted) return;

                    if (!success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            provider.errorMessage ?? 'Login failed',
                          ),
                        ),
                      );
                      return;
                    }

                    // 🔹 Step 2: Optional biometric (DO NOT BLOCK LOGIN)
                    final isBiometricAvailable = await biometricService
                        .isBiometricAvailable();

                    if (isBiometricAvailable) {
                      await biometricService.authenticate();
                      // ⚠️ result intentionally ignored (UX rule)
                    }

                    if (!mounted) return;

                    // 🔹 Step 3: Navigate to dashboard
                    // 🔥 Reload app session
                    await context.read<AppState>().loadCurrentUser();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don’t have an account? ",
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignupRegisterUi()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8), // 🔥 increases tap area
                child: Text(
                  "Sign up",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
