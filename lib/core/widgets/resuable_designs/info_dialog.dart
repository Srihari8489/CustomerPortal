import 'package:customerportal/core/utils/ticket_color_utils.dart';
import 'package:flutter/material.dart';

void showTicketDetailsDialog({
  required BuildContext context,
  required String title,
  required String description,
  required String ticketNo,
  required String status,
  required String type,
  required String contact,
  required String createdDate,
  required String updatedDate,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) {
      return Dialog(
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
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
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

                const SizedBox(height: 8),

                Text(
                  description.isNotEmpty
                      ? description
                      : "No description available",
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),

                const SizedBox(height: 16),
                _rowItem("Ticket No:", ticketNo),
                _rowItem("Status:", status, valueWidget: statusChip(status)),
                _rowItem("Type:", type, valueWidget: typeChip(type)),
                _rowItem("Contact:", contact),
                _rowItem("Created:", createdDate),
                _rowItem("Updated:", updatedDate),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget typeChip(String type) {
  final color = TicketColorUtils.categoryColor(type);

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      type,
      style: TextStyle(color: color, fontWeight: FontWeight.w600),
    ),
  );
}

Widget statusChip(String status) {
  final color = TicketColorUtils.statusColor(status);

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      status,
      style: TextStyle(color: color, fontWeight: FontWeight.w600),
    ),
  );
}

/// 🔹 Row widget
Widget _rowItem(String label, String value, {Widget? valueWidget}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        // const Spacer(),

        /// 👇 KEY CHANGE HERE
        valueWidget != null
            ? Align(
                alignment: Alignment.centerLeft,
                child: valueWidget, // chip stays wrap-content
              )
            : Expanded(
                child:
                    valueWidget ??
                    Text(
                      value,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
              ),
      ],
    ),
  );
}
