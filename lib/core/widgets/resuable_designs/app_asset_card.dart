import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppAssetCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int assetCountText;
  final String lastUpdateText;
  final Widget icon;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDownload;
  final Color accentColor;

  const AppAssetCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.assetCountText,
    required this.lastUpdateText,
    required this.icon,
    this.onTap,
    this.onEdit,
    this.onDownload,
    required this.accentColor, // 👈 ADD THIS
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.only(left: 12, top: 0), // ✅ ONLY LEFT GAP
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              /// 🔹 MAIN CONTENT
              Column(
                children: [
                  const SizedBox(height: 6), // space for floating icon
                  /// TOP ROW (TEXT + PILL)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(75, 0, 10, 6),
                    child: Row(
                      children: [
                        /// Title + subtitle
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                maxLines: 1,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                subtitle,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                maxLines: 1,
                              ),
                            ],
                          ),
                        ),

                        /// Assets pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Text(
                                'Assets ${assetCountText.toString()}',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 6),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// 🔹 BOTTOM BAR
                  Container(
                    width: double.infinity,
                    height: 38,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          accentColor.withOpacity(0.5),
                          accentColor.withOpacity(0.5),
                        ],
                      ),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        /// Centered text
                        Text(
                          lastUpdateText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        /// Right actions
                        Positioned(
                          right: 0,
                          child: Row(
                            children: [
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                                onPressed: onEdit,
                                icon: Image.asset(
                                  'assets/icons/pen.png',
                                  width: 20,
                                  height: 20,
                                  color: Colors.white, // optional tint
                                ),
                              ),
                              const SizedBox(width: 6),
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                                onPressed: onDownload,
                                icon: Image.asset(
                                  'assets/icons/download.png',
                                  width: 20,
                                  height: 20,
                                  color: Colors.white, // optional tint
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              /// 🔹 FLOATING ICON (OVERLAPS BOTTOM BAR)
              Positioned(
                left: 0,
                bottom: 25, // 🔥 overlaps half of bottom bar
                child: Container(
                  height: 65,
                  width: 65,
                  decoration: BoxDecoration(
                    // gradient: LinearGradient(
                    //   colors: [accentColor.withOpacity(0.2), accentColor.withOpacity(0.2)],
                    // ),
                    color: accentColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                      bottomLeft: Radius.circular(0), // 🔥 flat corner
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.18),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: SizedBox(width: 22, height: 22, child: icon),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
