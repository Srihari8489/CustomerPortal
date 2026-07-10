import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppSuccessDialog extends StatelessWidget {
  final String title;
  final String message;
  final String primaryButtonText;
  final VoidCallback onPrimaryTap;
  final VoidCallback? onClose;
  final IconData icon;

  const AppSuccessDialog({
    super.key,
    required this.title,
    required this.message,
    required this.primaryButtonText,
    required this.onPrimaryTap,
    this.onClose,
    this.icon = Icons.celebration,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// 🎉 Icon
            Container(
              height: 70,
              width: 80,
              decoration: BoxDecoration(
                color: AppColors.warning.withOpacity(0.25),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: AppColors.warning),
            ),

            const SizedBox(height: 10),

            /// Title
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),

            /// Message
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),

            const SizedBox(height: 20),

            /// Buttons
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: onPrimaryTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  primaryButtonText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// showDialog(
//                       context: context,
//                       barrierDismissible: false,
//                       builder: (_) => AppSuccessDialog(
//                         title: 'Ticket Created Successfully',
//                         message: 'Ticket ID: INFY-1304',
//                         primaryButtonText: 'Ticket',
//                         onPrimaryTap: () {
//                           Navigator.pop(context); // close dialog
//                           // Navigate to ticket detail page
//                         },
//                       ),
//                     );