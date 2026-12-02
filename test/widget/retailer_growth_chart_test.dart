import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:traders_retailer/features/admin/controllers/admin_dashboard_controller.dart';
import 'package:traders_retailer/features/admin/widgets/retailer_growth_chart.dart';
import 'package:traders_retailer/l10n/app_localizations.dart';

void main() {
  testWidgets('labels each month on the x-axis once', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          retailerGrowthProvider.overrideWithValue(
            AsyncValue.data([
              for (var m = 7; m <= 12; m++)
                MonthlyRetailerCount(DateTime(2026, m), m),
            ]),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: RetailerGrowthChart()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    for (final month in ['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']) {
      expect(find.text(month), findsOneWidget);
    }
  });
}
