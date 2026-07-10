import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class AppPrimaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool isLoading;

  const AppPrimaryButton({
    super.key,
    required this.title,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ScreenUtils.h(52),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ScreenUtils.r(14)),
          ),
          padding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ScreenUtils.r(14)),
            gradient: const LinearGradient(
              colors: [AppColors.btn1, AppColors.primary],
            ),
          ),
          child: Center(
            child: isLoading
                ? CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: ScreenUtils.r(2),
                  )
                : Text(
                    title,
                    style: TextStyle(
                      fontSize: ScreenUtils.sp(16),
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
