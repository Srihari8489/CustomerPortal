import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/views/asset_profile/view/asset_profile_ui.dart';
import 'package:customerportal/views/auth/data/user_model.dart';
import 'package:customerportal/views/auth/data/auth_repository.dart';
import 'package:customerportal/views/helpAndSupport/view/help_and_support.dart';
import 'package:customerportal/views/product/view/No_product.dart';
import 'package:customerportal/views/profile/view/welcome_ui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'profile_header_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool faceIdEnabled = false;
  Future<bool?> showLogoutConfirmDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Title
                const Text(
                  'Log out?',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 4),

                /// Message
                const Text(
                  'Are you sure you want to log out of \n your account?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),

                const SizedBox(height: 10),

                /// Actions
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, false),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(color: AppColors.textPrimary),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context, true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Logout',
                          style: TextStyle(color: AppColors.border),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select<AppState, UserModel?>(
      (state) => state.currentUser,
    );
    if (user == null) {
      // User data still loading
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Profile',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),

              const SizedBox(height: 16),

              /// Profile Card
              ProfileHeaderCard(
                name: user.name,
                username: user.userName,
                industry: user.email,
                avatarUrl: '',
              ),

              const SizedBox(height: 20),

              /// Settings
              SettingsTile(
                image: 'assets/icons/product.png',
                title: 'Products',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const NoProduct()),
                  );
                },
              ),

              SettingsTile(
                image: 'assets/icons/asset.png',
                title: 'Assets',

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AssetProfileUi()),
                  );
                },
              ),

              const SectionTitle('More'),

              SettingsTile(
                image: 'assets/icons/Notification.png',
                title: 'Help & Support',

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HelpAndSupport()),
                  );
                },
              ),

              SettingsTile(
                image: 'assets/icons/Heart.png',
                title: 'About Us',

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WelcomeUi()),
                  );
                },
              ),

              SettingsTile(
                image: 'assets/icons/Logout.png',
                title: 'Log out',
                onTap: () async {
                  // 🔥 1. Ask confirmation
                  final confirm = await showLogoutConfirmDialog(context);

                  if (confirm != true) return;

                  final authRepo = AuthRepository();

                  // 🔥 2. Clear auth + app state
                  await authRepo.logout();
                  context.read<AppState>().clear();

                  if (!context.mounted) return;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
