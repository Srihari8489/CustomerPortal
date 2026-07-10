import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OfferCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final DateTime validTill;

  final int discountPercent;
  final VoidCallback? onTap;

  /// 🔥 Dynamic color per offer
  final Color accentColor;

  const OfferCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.validTill,
    required this.discountPercent,
    required this.accentColor,
    this.onTap,
  });
  String formatValidTill(DateTime date) {
    return 'Valid till ${DateFormat('dd MMM yy').format(date)}';
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 130,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(18),
          // image: DecorationImage(
          //   image: AssetImage('assets/background/bg3.png'),
          //   fit: BoxFit.cover,
          // ),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.25), // 🎨 shadow color
              blurRadius: 5, // softness
              spreadRadius: 1,
              offset: const Offset(0, 0), // bottom shadow
            ),
          ],
        ),
        child: Row(
          children: [
            /// 🔴 LEFT DISCOUNT STRIP
            Container(
              width: 70,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                ),
              ),
              child: const RotatedBox(
                quarterTurns: -1,
                child: Center(
                  child: Text(
                    'DISCOUNT',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ),

            /// 🧾 CONTENT
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: accentColor,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Text(
                    //   subtitle,
                    //   style: const TextStyle(
                    //     fontSize: 14,
                    //     color: Colors.black87,
                    //   ),
                    // ),

                    /// 💥 PERCENTAGE
                    Row(
                      children: [
                        Text(
                          '$discountPercent% OFF',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: accentColor,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      formatValidTill(validTill),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    // /// CTA
                    // Container(
                    //   width: double.infinity,
                    //   padding: const EdgeInsets.symmetric(
                    //     horizontal: 14,
                    //     vertical: 6,
                    //   ),
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(20),
                    //     border: Border.all(color: accentColor),
                    //   ),
                    //   child: Center(
                    //     child: Text(
                    //       'Apply Code',
                    //       style: TextStyle(
                    //         color: accentColor,
                    //         fontWeight: FontWeight.w600,
                    //         fontSize: 13,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
