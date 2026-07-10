import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/views/auth/controller/signup_provider.dart';
import 'package:customerportal/views/auth/view/loginUI.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:provider/provider.dart';

class OtpVerificationUi extends StatefulWidget {
  final String email; // ✅ STORE EMAIL
  const OtpVerificationUi({super.key, required this.email});

  @override
  State<OtpVerificationUi> createState() => _OtpVerificationUiState();
}

class _OtpVerificationUiState extends State<OtpVerificationUi> {
  final _controllers = List.generate(6, (_) => TextEditingController());
  final _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Top Blur Image
            Image.asset(
              'assets/images/login_blur.png',
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: ScreenUtils.h(16)),

                  /// Back
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: BackButton(),
                  ),

                  SizedBox(height: ScreenUtils.h(20)),

                  /// Title
                  Text(
                    'Verification Code',
                    style: TextStyle(
                      fontSize: ScreenUtils.sp(22),
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  SizedBox(height: ScreenUtils.h(6)),

                  /// Subtitle
                  Text(
                    'We have sent the verification code to your email address',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: ScreenUtils.sp(14),
                      color: AppColors.textSecondary,
                    ),
                  ),

                  SizedBox(height: ScreenUtils.h(30)),

                  /// OTP boxes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      6,
                      (index) => _OtpBox(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        nextFocusNode: index < 5
                            ? _focusNodes[index + 1]
                            : null,
                        previousFocusNode: index > 0
                            ? _focusNodes[index - 1]
                            : null,
                      ),
                    ),
                  ),

                  SizedBox(height: ScreenUtils.h(30)),

                  /// Confirm button
                  AppPrimaryButton(
                    title: 'Confirm',
                    onTap: () async {
                      final otp = _controllers.map((c) => c.text).join();

                      if (otp.length != 6) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Enter valid 6-digit OTP'),
                          ),
                        );
                        return;
                      }

                      final provider = context.read<SignupProvider>();

                      final success = await provider.verifyOtp(
                        email: widget.email,
                        otp: otp,
                      );

                      if (success && mounted) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const Loginui()),
                          (_) => false,
                        );
                      }
                    },
                  ),

                  SizedBox(height: ScreenUtils.h(30)),

                  /// Login link
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const Loginui()),
                      );
                    },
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode? nextFocusNode;
  final FocusNode? previousFocusNode;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    this.nextFocusNode,
    this.previousFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ScreenUtils.w(45),
      child: RawKeyboardListener(
        focusNode: FocusNode(), // separate listener focus
        onKey: (event) {
          if (event is RawKeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.backspace) {
            if (controller.text.isEmpty && previousFocusNode != null) {
              previousFocusNode!.requestFocus();
            }
          }
        },
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: TextStyle(
            fontSize: ScreenUtils.sp(18),
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(vertical: ScreenUtils.h(14)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.r(12)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.r(12)),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.5,
              ),
            ),
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              // move forward
              if (nextFocusNode != null) {
                nextFocusNode!.requestFocus();
              } else {
                focusNode.unfocus();
              }
            } else {
              // value deleted, move backward
              if (previousFocusNode != null) {
                previousFocusNode!.requestFocus();
              }
            }
          },
        ),
      ),
    );
  }
}
