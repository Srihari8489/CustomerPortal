import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoAssets extends StatelessWidget {
  final VoidCallback onCreate;
  const NoAssets({super.key, required this.onCreate});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// Scrollable content
          Column(
            children: [
              Image.asset("assets/images/no_assets.png", height: 200.h),
              SizedBox(height: 15.h),
              Text(
                "Once assets are added, you’ll see them here.",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.icon,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
            ],
          ),

          /// Fixed bottom button
          AppPrimaryButton(
            title: "Create Asset Entry",
            onTap: onCreate, // 👈 delegate action
          ),
          const SizedBox(height: 20), // Bottom spacing
        ],
      ),
    );
  }
}
