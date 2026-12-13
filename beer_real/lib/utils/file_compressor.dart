import 'dart:io';

import 'package:file_compression_plus/file_compression_plus.dart';

Future<File> compressFile(File file) async {
  return await FileCompressor.compressImage(file: file);
}
