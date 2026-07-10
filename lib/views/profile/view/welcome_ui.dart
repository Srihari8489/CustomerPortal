import 'package:customerportal/app/dashboard.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/views/profile/view/services.dart';
import 'package:flutter/material.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:url_launcher/url_launcher.dart';

class WelcomeUi extends StatelessWidget {
  const WelcomeUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        automaticallyImplyLeading: false,
        elevation: 0,
        leading: BackButton(),
        title: Text('About Us'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          AppColors.success, // start
                          AppColors.primary, // end
                        ],
                      ).createShader(bounds),
                      child: Text(
                        'Welcome to',
                        style: TextStyle(
                          fontSize: ScreenUtils.sp(26),
                          fontWeight: FontWeight.w700,
                          color: Colors.white, // REQUIRED
                        ),
                      ),
                    ),
                    Text(
                      'Infygain Customer Portal!',
                      style: TextStyle(
                        fontSize: ScreenUtils.sp(22),
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    /// Description
                    Text(
                      'Everything you need in one place: track your requests, '
                      'manage your details, and get smooth, reliable sales and '
                      'service support, built for your convenience.',
                      style: TextStyle(
                        fontSize: ScreenUtils.sp(14),
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),

                    SizedBox(height: ScreenUtils.h(30)),

                    /// CTA Button
                    AppPrimaryButton(
                      title: "Let's Talk",
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DashboardUi(initialIndex: 2),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: ScreenUtils.h(14)),

                    /// Center Big Image (People collage)
                    Center(
                      child: Image.asset(
                        'assets/images/about1.png', // 👈 you add
                        fit: BoxFit.fill,
                      ),
                    ),

                    SizedBox(height: ScreenUtils.h(25)),

                    /// About Us
                    Text(
                      'About us',
                      style: TextStyle(
                        fontSize: ScreenUtils.sp(18),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: ScreenUtils.h(15)),

                    SizedBox(
                      width: ScreenUtils.w(250), // 👈 reduce width here
                      child: Text(
                        'We are a leading IT service provider in Coimbatore, delivering end-to-end solutions that ensure reliable and uninterrupted workflows for our customers.',
                        style: TextStyle(
                          fontSize: ScreenUtils.sp(16),
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ),

                    SizedBox(height: ScreenUtils.h(15)),
                  ],
                ),
                Positioned(
                  left: 270,
                  bottom: 50,
                  child:
                      /// Bottom Boy Illustration
                      Align(
                        alignment: Alignment.centerRight,
                        child: Image.asset(
                          'assets/images/about2.png', // 👈 you add
                          height: ScreenUtils.h(140),
                          fit: BoxFit.contain,
                        ),
                      ),
                ),
              ],
            ),
            Text(
              'We specialize in web development, IT infrastructure, networking, security, and ecommerce solutions, helping businesses scale with confidence. Our approach is simple: understand your needs, deliver practical solutions, and support you long-term.',
              style: TextStyle(
                fontSize: ScreenUtils.sp(16),
                color: AppColors.textSecondary,
                height: 1.4,
              ),
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 30),

            const Text(
              'What We Offer',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              textAlign: TextAlign.left,
            ),

            /// 🔹 Services Section (Web Dropdown)
            const ServicesSection(),

            const SizedBox(height: 16),

            _socialLinks(),
            SizedBox(height: 36),
          ],
        ),
      ),
    );
  }

  Widget _socialLinks() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _socialIcon(
              icon: 'assets/icons/icons8-instagram-logo-36.png',
              url: 'https://www.instagram.com/infygain/',
            ),
            const SizedBox(width: 18),
            _socialIcon(
              icon: 'assets/icons/icons8-linkedin-36.png',
              url: 'https://www.linkedin.com/company/infygain-technologies/',
            ),
            const SizedBox(width: 18),
            _socialIcon(
              icon: 'assets/icons/icons8-whatsapp-36.png',
              url: 'https://wa.me/919952141444',
            ),
            const SizedBox(width: 18),
            _socialIcon(
              icon: 'assets/icons/world-wide-web.png',
              url: 'https://infygain.com/',
            ),
          ],
        ),
        SizedBox(height: 30),
        const AppFooter(),
      ],
    );
  }

  Widget _socialIcon({required String icon, required String url}) {
    return InkWell(
      borderRadius: BorderRadius.circular(50),
      onTap: () async {
        final Uri uri = Uri.parse(url);

        final bool launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );

        if (!launched) {
          debugPrint('Could not launch $url');
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        child: Image.asset(icon, width: 18, height: 18),
      ),
    );
  }
}

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// 🔹 Logos Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                'assets/images/infy-logo.png',
                height: 25,
                fit: BoxFit.contain,
              ),
              Image.asset(
                'assets/images/groworkz.png',
                height: 20,
                fit: BoxFit.contain,
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// 🔹 Divider
          const Divider(color: Color(0xFFE0E0E0), thickness: 1),

          const SizedBox(height: 12),

          /// 🔹 Links
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _FooterLink(
                text: 'Privacy Policy',
                onTap: () {
                  // open privacy page
                },
              ),
              const SizedBox(width: 16),
              _FooterLink(
                text: 'Terms & Conditions',
                onTap: () {
                  // open terms page
                },
              ),
            ],
          ),

          const SizedBox(height: 26),

          /// 🔹 Copyright
          Text(
            '© 2025 Infygain Technologies. All Rights Reserved.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.lighttxt,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _FooterLink({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: Colors.grey.shade800,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
