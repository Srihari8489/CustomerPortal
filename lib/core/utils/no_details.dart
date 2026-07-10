import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoDetails extends StatelessWidget {
  final VoidCallback onCreate;
  const NoDetails({super.key, required this.onCreate});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// Scrollable content
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 30.h),
            Image.asset("assets/images/create_ticket.png", height: 200.h),
            SizedBox(height: 15.h),
            Text(
              "You haven’t raised any support tickets. If something needs attention, create a ticket and our team will help you out!",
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
          title: "Create Ticket",
          onTap: onCreate, // 👈 delegate action
        ),
        SizedBox(height: 12.h), // Bottom spacing
      ],
    );
  }
}
