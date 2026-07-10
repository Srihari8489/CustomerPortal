import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class TicketColorUtils {
  /// 🔥 PRIORITY COLORS
  static Color priorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'low':
        return Colors.green;
      case 'medium':
      case 'mediyum':
        return Colors.orange;
      case 'high':
        return Colors.red;
      case 'urgent':
        return Colors.deepPurple;
      default:
        return AppColors.primary;
    }
  }

  /// 🔥 STATUS / FLOW COLORS
  static Color statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'new':
        return Colors.blue;
      case 'inprogress':
        return Colors.orange;
      case 'assigned':
        return Colors.indigo;
      case 'requesting for price':
        return Colors.purple;
      case 'waiting for customer confirmation':
        return Colors.amber;
      case 'partial completed':
        return Colors.teal;
      case 'rejected':
        return Colors.red;
      case 'cancelled':
        return Colors.grey;
      default:
        return AppColors.primary;
    }
  }

  /// 🔥 CATEGORY / TYPE COLORS (NEW)
  static Color categoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'question':
        return Colors.blueGrey;
      case 'incident':
        return Colors.deepOrange;
      case 'problem':
        return Colors.redAccent;
      default:
        return AppColors.primary;
    }
  }
}
