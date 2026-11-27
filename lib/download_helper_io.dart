import 'dart:io';
// ignore: unnecessary_import
import 'dart:typed_data';
import 'package:flutter/services.dart';

const MethodChannel _downloadsChannel = MethodChannel('kindspark/downloads');

Future<String?> saveBytesToAndroidDownloads({
  required String fileName,
  required Uint8List bytes,
  String mimeType = 'application/pdf',
}) async {
  if (!Platform.isAndroid) return null;
  try {
    return await _downloadsChannel.invokeMethod<String>('saveToDownloads', {
      'fileName': fileName,
      'bytes': bytes,
      'mimeType': mimeType,
    });
  } catch (_) {
    return null;
  }
}
