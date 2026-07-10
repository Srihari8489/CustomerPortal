import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_text_field.dart';
import 'package:customerportal/views/auth/data/sign_up_model.dart';
import 'package:customerportal/views/auth/controller/signup_provider.dart';
import 'package:customerportal/views/auth/view/loginUI.dart';
import 'package:customerportal/views/auth/view/otp_verification_ui.dart';
import 'package:flutter/material.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:provider/provider.dart';

class SignupRegisterUi extends StatefulWidget {
  const SignupRegisterUi({super.key});

  @override
  State<SignupRegisterUi> createState() => _SignupRegisterUiState();
}

class _SignupRegisterUiState extends State<SignupRegisterUi> {
  final _formKey = GlobalKey<FormState>();

  // 🔹 Controllers
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final addr1Ctrl = TextEditingController();
  final addr2Ctrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final stateCtrl = TextEditingController();
  final pinCtrl = TextEditingController();
  final countryCtrl = TextEditingController();
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final signupProvider = context.watch<SignupProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/login_blur.png',
                width: double.infinity,
                fit: BoxFit.contain,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const BackButton(),
                        Text(
                          'Register',
                          style: TextStyle(
                            fontSize: ScreenUtils.sp(22),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: ScreenUtils.h(20)),

                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: firstNameCtrl,
                            hint: 'First Name *',
                            validator: (v) => v == null || v.isEmpty
                                ? 'Name is required'
                                : null,
                          ),
                        ),
                        SizedBox(width: ScreenUtils.w(12)),
                        Expanded(
                          child: AppTextField(
                            controller: lastNameCtrl,
                            hint: 'Last Name',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtils.h(12)),
                    AppTextField(
                      controller: mobileCtrl,
                      hint: 'Mobile Number *',
                      keyboardType: TextInputType.phone,
                      validator: (v) => v == null || v.isEmpty
                          ? 'Mobile Number is required'
                          : null,
                    ),
                    SizedBox(height: ScreenUtils.h(12)),
                    AppTextField(
                      controller: emailCtrl,
                      hint: 'Email *',
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Email is required' : null,
                    ),
                    SizedBox(height: ScreenUtils.h(12)),
                    AppTextField(controller: addr1Ctrl, hint: 'Address Line 1'),
                    SizedBox(height: ScreenUtils.h(12)),
                    AppTextField(controller: addr2Ctrl, hint: 'Address Line 2'),
                    SizedBox(height: ScreenUtils.h(12)),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: cityCtrl,
                            hint: 'City',
                          ),
                        ),
                        SizedBox(width: ScreenUtils.w(12)),
                        Expanded(
                          child: AppTextField(
                            controller: stateCtrl,
                            hint: 'State',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtils.h(12)),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: pinCtrl,
                            hint: 'Pincode',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        SizedBox(width: ScreenUtils.w(12)),
                        Expanded(
                          child: AppTextField(
                            controller: countryCtrl,
                            hint: 'Country',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtils.h(12)),
                    AppTextField(
                      controller: usernameCtrl,
                      hint: 'Username *',
                      validator: (v) => v == null || v.isEmpty
                          ? 'Username is required'
                          : null,
                    ),
                    SizedBox(height: ScreenUtils.h(12)),
                    AppTextField(
                      controller: passwordCtrl,
                      hint: 'Password *',
                      obscureText: true,
                      validator: (v) => v == null || v.isEmpty
                          ? 'Password is required'
                          : null,
                    ),

                    SizedBox(height: ScreenUtils.h(30)),

                    AppPrimaryButton(
                      title: 'Register',
                      isLoading: signupProvider.isLoading,
                      onTap: () async {
                        if (!_formKey.currentState!.validate()) return;
                        final model = SignupModel(
                          name: '${firstNameCtrl.text} ${lastNameCtrl.text}',
                          email: emailCtrl.text.trim(),
                          mobile: mobileCtrl.text.trim(),
                          username: usernameCtrl.text.trim(),
                          password: passwordCtrl.text.trim(),
                          address: Address(
                            addressLine1: addr1Ctrl.text.trim(),
                            addressLine2: addr2Ctrl.text.trim(),
                            city: cityCtrl.text.trim(),
                            state: stateCtrl.text.trim(),
                            pinCode: pinCtrl.text.trim(),
                            country: countryCtrl.text.trim(),
                          ),
                        );

                        final success = await signupProvider.signup(model);

                        if (success && mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  OtpVerificationUi(email: emailCtrl.text),
                            ),
                          );
                        }
                      },
                    ),

                    SizedBox(height: ScreenUtils.h(20)),

                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const Loginui()),
                        );
                      },
                      child: Center(
                        child: Text.rich(
                          TextSpan(
                            text: 'Already have an account? ',
                            children: [
                              TextSpan(
                                text: 'Log in',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
