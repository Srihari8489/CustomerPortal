import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ForgotPasswordUi extends StatelessWidget {
  const ForgotPasswordUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 Top Blur Image
          Image.asset(
            'assets/images/login_blur.png',
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          /// 🔹 CONTENT
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 30),

                  /// Back Button
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                      ),

                      /// Title
                      const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// Subtitle
                  const Text(
                    "If you have any password-related issues, please reach out to:",
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// Contact Cards
                  _contactCard("+91 99521 41444"),
                  const SizedBox(height: 14),
                  _contactCard("+91 91235 55010"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 CONTACT CARD
  Widget _contactCard(String number) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () async {
        final Uri phoneUri = Uri(
          scheme: 'tel',
          path: number.replaceAll(' ', ''),
        );
        if (await canLaunchUrl(phoneUri)) {
          await launchUrl(phoneUri);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Image.asset('assets/icons/Call.png', width: 20, height: 20),
            const SizedBox(width: 14),
            Text(
              number,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
