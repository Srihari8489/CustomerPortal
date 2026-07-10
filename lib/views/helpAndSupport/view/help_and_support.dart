import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpAndSupport extends StatelessWidget {
  const HelpAndSupport({super.key});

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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Title
                  Stack(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back),
                          ),
                        ],
                      ),

                      Positioned(
                        right: 85,
                        top: 6,
                        child: const Text(
                          "Help and Support",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        /// Back Button
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// Subtitle
                  const Text(
                    "If you have any password-related issues, please reach out to :",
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
                  const SizedBox(height: 14),
                  _contactCard("+91 9087724444"),
                  // SizedBox(height: 160),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Text(
                      //   'Inf technology',
                      //   style: TextStyle(
                      //     fontSize: 16,
                      //     color: AppColors.iconLight,
                      //   ),
                      // ),
                      Text(
                        'Hari Complex, opp Prozone Mall,',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.iconLight,
                        ),
                      ),
                      Text(
                        'Coimbatore, Tamil Nadu 641035',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.iconLight,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 36),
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
