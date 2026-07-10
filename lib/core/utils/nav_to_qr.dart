import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';

class AppSnackBar {
  static void showDownloadSuccess(
    BuildContext context, {
    required String message,
    required String filePath,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'VIEW',
          onPressed: () {
            OpenFile.open(filePath);
          },
        ),
      ),
    );
  }
}
