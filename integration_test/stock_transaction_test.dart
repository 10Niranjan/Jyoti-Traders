// The live-mode stock transaction, on a device, against the local Firebase
// emulators with the real firestore.rules. Never touches the real project.
//
//   firebase emulators:exec --only firestore,auth --project demo-jyoti \
//     "flutter test integration_test/stock_transaction_test.dart -d emulator-5554"
import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:integration_test/integration_test.dart';
import 'package:traders_retailer/data/datasources/remote/product_remote_datasource.dart';
import 'package:traders_retailer/domain/exceptions/domain_exceptions.dart';

const _project = 'demo-jyoti';
const _host = '10.0.2.2'; // the computer, as seen from an Android emulator

/// One simulated phone: its own Firebase app, so its own cache and session.
Future<FirebaseFirestore> _phone(String name, {int port = 8080}) async {
  final app = await Firebase.initializeApp(
    name: name,
    options: const FirebaseOptions(
      apiKey: 'emulator-key',
      appId: '1:1:android:1',
      messagingSenderId: '1',
      projectId: _project,
    ),
  );
  final db = FirebaseFirestore.instanceFor(app: app);
  db.useFirestoreEmulator(_host, port);
  db.settings = db.settings.copyWith(persistenceEnabled: false);
  return db;
}

/// Writes a document past the security rules (emulator-only "owner" token).
Future<void> _seed(String path, Map<String, Object> data) async {
  Map<String, Object> value(Object v) => switch (v) {
    bool b => {'booleanValue': b},
    num n => {'doubleValue': n},
    _ => {'stringValue': '$v'},
  };
  final client = HttpClient();
  final request = await client.patchUrl(
    Uri.parse(
      'http://$_host:8080/v1/projects/$_project/databases/(default)/documents/$path',
    ),
  );
  request.headers
    ..set('Authorization', 'Bearer owner')
    ..contentType = ContentType.json;
  request.write(
    jsonEncode({'fields': data.map((k, v) => MapEntry(k, value(v)))}),
  );
  final response = await request.close();
  expect(response.statusCode, 200, reason: 'seeding $path');
  await response.drain<void>();
  client.close();
}

Future<ProductRemoteDatasource> _approvedRetailer(String name) async {
  final db = await _phone(name);
  final auth = FirebaseAuth.instanceFor(app: db.app);
  await auth.useAuthEmulator(_host, 9099);
  final user = await auth.createUserWithEmailAndPassword(
    email: '$name-${DateTime.now().microsecondsSinceEpoch}@example.com',
    password: 'Emulator#123',
  );
  await _seed('users/${user.user!.uid}', {
    'role': 'customer',
    'status': 'approved',
  });
  return ProductRemoteDatasource(
    firestore: db,
    catalogBox: Hive.box('it_catalog'),
  );
}

Future<void> _seedProduct(String id, double stock) => _seed('products/$id', {
  'name': 'Rice $id',
  'categoryId': 'c1',
  'price': 1000,
  'unit': 'box',
  'stock': stock,
  'isActive': true,
});

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late ProductRemoteDatasource a;
  late ProductRemoteDatasource b;

  setUpAll(() async {
    await Hive.initFlutter();
    await Hive.openBox('it_catalog');
    a = await _approvedRetailer('phone-a');
    b = await _approvedRetailer('phone-b');
  });

  Future<Object?> take(ProductRemoteDatasource phone, Map<String, double> d) =>
      phone
          .adjustStock(d, requireAll: true)
          .then<Object?>((_) => null, onError: (Object e) => e);

  testWidgets('two phones taking the last units: exactly one wins', (_) async {
    for (var round = 0; round < 10; round++) {
      final id = 'race$round';
      await _seedProduct(id, 3);

      final results = await Future.wait([
        take(a, {id: -3}),
        take(b, {id: -3}),
      ]);

      expect(
        results.whereType<InsufficientStockException>(),
        hasLength(1),
        reason: 'round $round: $results',
      );
      expect(results.where((r) => r == null), hasLength(1));
      expect((await a.getProductById(id))!.stock, 0);
    }
  });

  testWidgets('one short line takes nothing from the others', (_) async {
    await _seedProduct('plenty', 10);
    await _seedProduct('scarce', 1);

    final result = await take(a, {'plenty': -2, 'scarce': -2});

    expect(result, isA<InsufficientStockException>());
    expect((await a.getProductById('plenty'))!.stock, 10);
    expect((await a.getProductById('scarce'))!.stock, 1);
  });

  testWidgets('with no connection it fails instead of waiting forever', (
    _,
  ) async {
    final offline = ProductRemoteDatasource(
      firestore: await _phone('phone-offline', port: 1),
      catalogBox: Hive.box('it_catalog'),
    );
    final watch = Stopwatch()..start();

    final result = await take(offline, {'plenty': -1});

    // ignore: avoid_print
    print('OFFLINE: failed after ${watch.elapsed.inSeconds}s with $result');
    expect(result, isA<FirebaseException>());
    expect((result! as FirebaseException).code, 'unavailable');
  });
}
