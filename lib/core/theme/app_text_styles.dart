import 'package:flutter/material.dart';

class AppTextStyles {
  // Headings
  static const heading = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 22,
    fontWeight: FontWeight.w700,
  );

  // Body text
  static const body = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  // Labels & buttons
  static const label = TextStyle(
    fontFamily: 'Inter',
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  // Code / Serial / IDs
  static const mono = TextStyle(
    fontFamily: 'RobotoMono',
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  // Accent / Decorative (use rarely)
  static const accent = TextStyle(
    fontFamily: 'DancingScript',
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );
}
