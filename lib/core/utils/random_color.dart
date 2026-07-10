import 'dart:ui';

const List<Color> assetGradientColors = [
  Color(0xFF7A5EA6),
  Color(0xFF16A34A),
  Color(0xFF2563EB),
  Color(0xFF4A6FA5),
  Color(0xFF9B51E0),
  Color(0xFF27AE60),
  Color(0xFFEB5757),
  Color(0xFFFF6B6B),
  Color(0xFFF2B705),
  Color(0xFF6B7280),
];

Color pickAssetColorByIndex(int index) {
  return assetGradientColors[index % assetGradientColors.length];
}

Color pickAssetColorById(String id) {
  final hash = id.hashCode.abs();
  return assetGradientColors[hash % assetGradientColors.length];
}
