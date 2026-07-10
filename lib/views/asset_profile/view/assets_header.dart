// ignore_for_file: use_build_context_synchronously

import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/views/asset_profile/controller/asset_profile_provider.dart';
import 'package:customerportal/views/asset_profile/view/add_asset_profile_ui.dart';
import 'package:flutter/material.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:provider/provider.dart';

class AssetsHeader extends StatelessWidget {
  const AssetsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(12)),
      child: Column(
        children: [
          SizedBox(height: 20),
          Row(
            children: [
              /// Back Arrow
              IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  size: ScreenUtils.sp(22),
                  color: AppColors.textPrimary,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),

              /// Title + Subtitle
              Text(
                'ASSETS',
                style: TextStyle(
                  fontSize: ScreenUtils.sp(18),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),

              /// Action Icons
              Row(
                children: [
                  _HeaderIcon(
                    icon: 'assets/icons/add.png',
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddAssetProfileUi(),
                        ),
                      );

                      if (result == true) {
                        final appState = context.read<AppState>();
                        context.read<AssetProfileProvider>().fetchAssetProfiles(
                          clientId: appState.currentUser!.id,
                        );
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  final String icon;
  final VoidCallback onTap;

  const _HeaderIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Image.asset(icon, width: 20, height: 20),
    );
  }
}
