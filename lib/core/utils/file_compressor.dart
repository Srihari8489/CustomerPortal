import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class FileCompressor {
  static Future<File> compressImage(File file) async {
    final dir = await getTemporaryDirectory();
    final targetPath = '${dir.path}/${basename(file.path)}';

    final XFile? compressed = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 70, // 🔥 60–80 ideal
    );

    // ✅ Convert XFile → File
    if (compressed != null) {
      return File(compressed.path);
    }

    // fallback (no compression)
    return file;
  }
}
