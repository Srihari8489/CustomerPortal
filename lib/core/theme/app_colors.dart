import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // prevent instantiation

  /// 🔵 Primary Brand Colors
  static const Color primary = Color(0xFF3B6CF0);
  static const Color primaryDark = Color(0xFF2451D4);
  static const Color primaryLight = Color(0xFF6F8EF6);

  /// ⚪ Backgrounds
  static const Color background = Colors.white;
  static const Color surface = Colors.white;

  /// ⚫ Text Colors
  static const Color textPrimary = Color(0xFF1C1C1C);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);

  //Buttons
  static const Color btn1 = Color(0xFF1D61E7);

  /// 🔲 Borders & Divider
  static const Color border = Color(0xFFE5E7EB);
  static const Color divider = Color(0xFFF1F5F9);
  static const Color lighttxt = Color(0xFFABABAB);

  /// 🟢 Status Colors
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF0EA5E9);
  static const Color pink = Color(0xFFEE3572);

  /// 🧊 Icons
  static const Color icon = Color(0xFF6B7280);
  static const Color iconLight = Color(0xFF9CA3AF);

  /// 🌫 Disabled
  static const Color disabled = Color(0xFFCBD5E1);

  //light colors
  static const Color btnlight1 = Color.fromARGB(29, 156, 237, 255);

  /// 🔹 Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
