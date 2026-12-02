import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:traders_retailer/core/utils/share_file.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the shared file keeps the name it was given', () async {
    List<Object?>? paths;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('dev.fluttercommunity.plus/share'),
          (call) async {
            paths = (call.arguments as Map)['paths'] as List<Object?>;
            return 'ok';
          },
        );

    await shareBytesAsFile(
      Uint8List.fromList([1, 2, 3]),
      name: 'Invoice-ABCD1234.pdf',
      mimeType: 'application/pdf',
      subject: 'Invoice',
    );

    final path = paths!.single! as String;
    expect(path, endsWith('/Invoice-ABCD1234.pdf'));
    expect(File(path).readAsBytesSync(), [1, 2, 3]);
  });
}
