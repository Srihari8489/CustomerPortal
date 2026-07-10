import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/theme/app_text_styles.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/core/utils/ticket_color_utils.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AppTicketCard extends StatelessWidget {
  final String priority; // LOW, MEDIUM, HIGH
  final String ticketId;
  final String title;
  final String type;
  final String status;
  final String contactName;
  final String mobileNumber;
  final VoidCallback? onTap;

  const AppTicketCard({
    super.key,
    required this.priority,
    required this.ticketId,
    required this.title,
    required this.type,
    required this.status,
    required this.contactName,
    required this.mobileNumber,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/background/Ticket base.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            /// 🔹 LEFT PRIORITY STRIP
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Row(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  RotatedBox(
                    quarterTurns: -5,
                    child: Text(
                      priority.toUpperCase(),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: ScreenUtils.sp(14),
                      ),
                    ),
                  ),

                  RotatedBox(
                    quarterTurns: -5,
                    child: Text(
                      ticketId,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: ScreenUtils.sp(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// 🔹 MAIN CONTENT
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: ScreenUtils.h(6),
                  horizontal: ScreenUtils.w(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: ScreenUtils.sp(18),
                        fontWeight: FontWeight.w600,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 1,
                    ),
                    SizedBox(height: 5),

                    /// Info Row
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _InfoColumn(label: 'Type', value: type),
                            _StatusColumn(status: status),
                            Row(
                              children: [
                                Icon(
                                  Icons.arrow_right_alt_outlined,
                                  color: AppColors.iconLight.withOpacity(0.3),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: ScreenUtils.h(10)),
                        _ContactColumn(
                          name: contactName,
                          mobileNumber: mobileNumber,
                        ),
                      ],
                    ),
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

class _InfoColumn extends StatelessWidget {
  final String label;
  final String value;

  const _InfoColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final color = TicketColorUtils.categoryColor(value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
        ),
        SizedBox(height: ScreenUtils.h(4)),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenUtils.w(10),
            vertical: ScreenUtils.h(4),
          ),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(ScreenUtils.r(6)),
          ),
          child: Text(
            value,
            style: AppTextStyles.body.copyWith(
              fontSize: ScreenUtils.sp(15),
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusColumn extends StatelessWidget {
  final String status;

  const _StatusColumn({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = TicketColorUtils.statusColor(status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status',
          style: TextStyle(
            fontSize: ScreenUtils.sp(13),
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: ScreenUtils.h(4)),
        Container(
          width: 100,
          constraints: BoxConstraints(
            maxWidth: ScreenUtils.w(140), // 👈 VERY IMPORTANT
          ),
          padding: EdgeInsets.symmetric(
            horizontal: ScreenUtils.w(10),
            vertical: ScreenUtils.h(4),
          ),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(ScreenUtils.r(6)),
          ),
          child: Text(
            status,
            maxLines: 1, // 🔥 IMPORTANT
            softWrap: false, // 🔥 IMPORTANT
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: ScreenUtils.sp(13),
              fontWeight: FontWeight.w600,
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _ContactColumn extends StatelessWidget {
  final String mobileNumber;
  final String name;

  const _ContactColumn({required this.name, required this.mobileNumber});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        if (mobileNumber.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Phone number not available')),
          );
          return;
        }

        // 🔥 SANITIZE NUMBER (THIS IS THE FIX)
        final String cleanedNumber = mobileNumber
            .replaceAll(RegExp(r'[^0-9+]'), '') // remove spaces & junk
            .trim();

        final String formattedNumber = cleanedNumber.startsWith('+')
            ? cleanedNumber
            : '+$cleanedNumber';

        debugPrint('Dialing number: $formattedNumber'); // 👈 verify once

        final Uri uri = Uri.parse('tel:$formattedNumber');

        final bool launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );

        if (!launched && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not open dialer')),
          );
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact',
            style: TextStyle(
              fontSize: ScreenUtils.sp(13),
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: ScreenUtils.h(4)),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtils.w(8),
              vertical: ScreenUtils.h(6),
            ),
            decoration: BoxDecoration(
              color: AppColors.iconLight.withOpacity(0.1),
              borderRadius: BorderRadius.circular(ScreenUtils.r(8)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(
                    'assets/icons/call2.png',
                    width: 16,
                    height: 16,
                  ),
                ),

                SizedBox(width: ScreenUtils.w(6)),
                Text(
                  name,
                  style: TextStyle(
                    fontSize: ScreenUtils.sp(14),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
