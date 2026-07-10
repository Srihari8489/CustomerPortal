import 'package:customerportal/core/network/api_endpoints.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

void showAssetEntryDetailsDialog({
  required BuildContext context,
  required String title,
  required String assetCode,
  required String serialNumber,
  required String modelNumber,
  required String brand,
  required String status,
  List<String>? attachments, // 👈 CHANGE HERE
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) {
      return Dialog(
        backgroundColor: AppColors.background,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.white, Color(0xFFEFF8F2)],
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔹 HEADER
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            assetCode,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset(
                        'assets/icons/cancel.png',
                        width: 22,
                        height: 22,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// 🔹 DETAILS
                _rowItem("Serial Number", serialNumber),
                _rowItem("Model Number", modelNumber),
                _rowItem("Brand", brand),

                /// 🔹 STATUS ROW
                _rowItem("Status", status, valueWidget: _statusChip(status)),

                const SizedBox(height: 16),

                /// 🔹 ATTACHMENT
                if (attachments != null && attachments.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      const Text(
                        "Attachments",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),

                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: attachments.map((url) {
                          final imageUrl =
                              '${ApiEndpoints.baseUrl}/static/uploads/images/$url';

                          return InkWell(
                            onTap: () => showImagePreview(context, imageUrl),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                imageUrl,
                                height: 90,
                                width: 90,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.broken_image, size: 40),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

void showImagePreview(BuildContext context, String imageUrl) {
  showDialog(
    context: context,
    barrierColor: Colors.black,
    builder: (_) {
      return Dialog(
        backgroundColor: Colors.black,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.broken_image, color: Colors.white),
                ),
              ),
            ),

            /// ❌ Close button
            Positioned(
              top: 40,
              right: 20,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: Image.asset(
                  'assets/icons/cancel.png',
                  width: 22,
                  height: 22,
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

Widget _statusChip(String status) {
  final isActive = status.toLowerCase() == 'active';

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(
      color: isActive ? AppColors.success : Colors.red,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      status,
      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
    ),
  );
}

Widget _rowItem(String label, String value, {Widget? valueWidget}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          child: Text(
            "$label:",
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.icon,
              fontSize: 18,
            ),
          ),
        ),

        /// 🔥 CHANGE IS HERE
        Flexible(
          fit: FlexFit.loose,
          child:
              valueWidget ??
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.iconLight,
                  fontSize: 18,
                ),
              ),
        ),
      ],
    ),
  );
}
