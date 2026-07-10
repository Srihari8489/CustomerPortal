import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTopSnackbar {
  static OverlayEntry? _overlayEntry;

  AppTopSnackbar(BuildContext context, {required String message});

  static void show(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 1),
  }) {
    _overlayEntry?.remove();

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 12,
        left: 16,
        right: 16,
        child: _TopSnack(message: message),
      ),
    );

    Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);

    Future.delayed(duration, () {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
  }
}

class _TopSnack extends StatelessWidget {
  final String message;

  const _TopSnack({required this.message});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          message,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }
}
