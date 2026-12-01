import 'dart:io';
import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

/// Shares [bytes] as a file called [name]. Goes through a real temp file
/// because `XFile.fromData` drops its name on Android and iOS, so the receiver
/// got a random id instead of "Invoice-1234.pdf".
Future<void> shareBytesAsFile(
  Uint8List bytes, {
  required String name,
  required String mimeType,
  required String subject,
}) async {
  final dir = Directory.systemTemp.createTempSync('share');
  final file = File('${dir.path}/$name')..writeAsBytesSync(bytes);
  await Share.shareXFiles([
    XFile(file.path, mimeType: mimeType),
  ], subject: subject);
}
