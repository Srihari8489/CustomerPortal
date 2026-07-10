// ignore_for_file: use_build_context_synchronously

import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/app_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QrScannerUi extends StatefulWidget {
  const QrScannerUi({super.key});

  @override
  State<QrScannerUi> createState() => _QrScannerUiState();
}

class _QrScannerUiState extends State<QrScannerUi> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
  );

  String? scannedValue;
  bool _handlingResult = false;

  /// 📷 Camera scan handler
  Future<void> _handleRead(String value) async {
    if (_handlingResult) return;
    _handlingResult = true;

    setState(() => scannedValue = value);

    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) Navigator.pop(context, value);

    _handlingResult = false;
  }

  /// 🖼 Gallery scan (SAFE)
  Future<void> _pickFromGallery() async {
    try {
      final XFile? file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );

      if (file == null) return;

      final result = await _controller.analyzeImage(file.path);

      if (result!.barcodes.isNotEmpty) {
        final value = result.barcodes.first.rawValue;
        if (value != null && value.isNotEmpty) {
          await _handleRead(value);
          return;
        }
      }

      AppTopSnackbar.show(context, message: 'No QR found in image');
    } catch (e) {
      AppTopSnackbar.show(context, message: 'Failed to read image');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Scan QR'),
        backgroundColor: AppColors.primary,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          /// 🔹 Camera
          MobileScanner(
            controller: _controller,
            onDetect: (capture) {
              final barcode = capture.barcodes.first;
              final value = barcode.rawValue;
              if (value != null) {
                _handleRead(value);
              }
            },
          ),

          /// 🔹 Scanner box
          Center(
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.orange, width: 3),
              ),
            ),
          ),

          /// 🔹 Bottom card
          Positioned(left: 16, right: 16, bottom: 24, child: _resultCard()),
        ],
      ),
    );
  }

  Widget _resultCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.photo_library_outlined,
                  color: AppColors.primary,
                  size: 40,
                ),
                onPressed: _pickFromGallery,
              ),
              Text("Upload from gallery"),
            ],
          ),
          const Text(
            'Scanned Result',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            scannedValue ?? 'Scan a QR code',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: scannedValue == null ? Colors.grey : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
