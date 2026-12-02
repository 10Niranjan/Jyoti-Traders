// A retailer's whole order on a real device, on the built-in demo data, with
// Flutter's accessibility guidelines checked on each screen on the way.
//
//   flutter test integration_test/retailer_flow_test.dart \
//     -d emulator-5554 --dart-define=DEMO_MODE=true
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:traders_retailer/main.dart' as app;
import 'package:traders_retailer/shared/widgets/add_to_cart_pill.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('demo retailer places an order', (tester) async {
    expect(
      const bool.fromEnvironment('DEMO_MODE'),
      isTrue,
      reason: 'run with --dart-define=DEMO_MODE=true, or this hits live data',
    );
    final semantics = tester.ensureSemantics();

    // The app installs Crashlytics error hooks; the test needs its own back.
    final flutterError = FlutterError.onError;
    final platformError = PlatformDispatcher.instance.onError;
    app.main();
    await tester.pump(const Duration(seconds: 5));
    FlutterError.onError = flutterError;
    PlatformDispatcher.instance.onError = platformError;

    // Not pumpAndSettle: the app has looping animations.
    Future<void> waitFor(Finder finder) async {
      for (var i = 0; i < 150 && finder.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(finder, findsWidgets);
      await tester.pump(const Duration(seconds: 1));
    }

    Future<void> tap(Finder finder) async {
      await waitFor(finder);
      await tester.ensureVisible(finder.first);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(finder.first);
      await tester.pump(const Duration(seconds: 1));
    }

    // Reported, not failed: findings are triaged by hand.
    Future<void> accessibility(String screen) async {
      for (final guideline in [
        androidTapTargetGuideline,
        labeledTapTargetGuideline,
        textContrastGuideline,
      ]) {
        final result = await guideline.evaluate(tester);
        if (!result.passed) {
          debugPrint('A11Y [$screen] ${guideline.description}\n${result.reason}');
        }
      }
    }

    await waitFor(find.byType(Scaffold));
    await tester.pump(const Duration(seconds: 4));
    if (find.text('Skip').evaluate().isNotEmpty) await tap(find.text('Skip'));

    await waitFor(find.text('Sign In'));
    await accessibility('login');
    await tap(find.textContaining('Retailer'));

    await waitFor(find.byType(TextField));
    await accessibility('home');
    await tester.enterText(find.byType(TextField).first, 'Basmati');
    await waitFor(find.byType(AddToCartPill));
    FocusManager.instance.primaryFocus?.unfocus();
    await accessibility('search results');

    await tap(find.byType(AddToCartPill));
    await waitFor(find.textContaining('to Cart'));
    await tester.enterText(find.byType(TextField).last, '2');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(seconds: 1));
    await accessibility('quantity sheet');
    await tap(find.textContaining('to Cart'));

    await tap(find.text('View Cart'));
    await waitFor(find.text('Proceed to Checkout'));
    await accessibility('cart');
    await tap(find.text('Proceed to Checkout'));

    await waitFor(find.text('Delivery Address'));
    await accessibility('checkout');
    await tap(find.text('Place Order'));

    await waitFor(find.textContaining('Order Placed'));
    await accessibility('order success');
    semantics.dispose();
  });
}
