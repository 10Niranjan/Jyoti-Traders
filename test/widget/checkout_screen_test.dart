import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:traders_retailer/data/models/user_model.dart';
import 'package:traders_retailer/data/repositories/auth_repository_provider.dart';
import 'package:traders_retailer/data/repositories/repository_providers.dart';
import 'package:traders_retailer/domain/entities/address_entity.dart';
import 'package:traders_retailer/domain/entities/bank_details_entity.dart';
import 'package:traders_retailer/domain/entities/business_hours_entity.dart';
import 'package:traders_retailer/domain/entities/cart_item_entity.dart';
import 'package:traders_retailer/domain/entities/delivery_config_entity.dart';
import 'package:traders_retailer/domain/entities/notification_preferences_entity.dart';
import 'package:traders_retailer/domain/entities/order_entity.dart';
import 'package:traders_retailer/domain/entities/product_entity.dart';
import 'package:traders_retailer/domain/repositories/delivery_config_repository.dart';
import 'package:traders_retailer/domain/repositories/order_repository.dart';
import 'package:traders_retailer/domain/repositories/product_repository.dart';
import 'package:traders_retailer/domain/value_objects/money.dart';
import 'package:traders_retailer/features/checkout/screens/checkout_screen.dart';
import 'package:traders_retailer/l10n/app_localizations.dart';

import '../helpers/fake_auth_repository.dart';
import '../helpers/fake_cart_repository.dart';
import '../helpers/test_viewport.dart';

/// Live Firestore with no network: a write's future never completes.
class OfflineAuthRepository extends FakeAuthRepository {
  OfflineAuthRepository(super.user);

  @override
  Future<UserModel?> updateProfile({
    required String uid,
    String? name,
    String? phone,
    String? businessName,
    String? photoUrl,
    AddressEntity? address,
    List<AddressEntity>? savedAddresses,
    String? gstNumber,
    BankDetailsEntity? bankDetails,
    BusinessHoursEntity? businessHours,
    NotificationPreferencesEntity? notificationPreferences,
  }) => Completer<UserModel?>().future;
}

class MockOrderRepository extends Mock implements OrderRepository {}

class MockProductRepository extends Mock implements ProductRepository {}

class MockDeliveryConfigRepository extends Mock
    implements DeliveryConfigRepository {}

class FakeOrder extends Fake implements OrderEntity {}

void main() {
  useTallTestViewport();
  setUpAll(() => registerFallbackValue(FakeOrder()));

  testWidgets('a profile save that never returns does not hold up the order', (
    tester,
  ) async {
    final orders = MockOrderRepository();
    final products = MockProductRepository();
    final delivery = MockDeliveryConfigRepository();
    when(() => orders.placeOrder(any())).thenAnswer((_) async {});
    when(() => products.getProductById('p1')).thenAnswer(
      (_) async => ProductEntity(
        id: 'p1',
        name: 'Rice',
        categoryId: 'c1',
        imageUrl: '',
        price: Money(3000),
        unit: ProductUnit.box,
        stock: 10,
        isActive: true,
      ),
    );
    when(
      () => products.adjustStock(any(), requireAll: true),
    ).thenAnswer((_) async {});
    when(delivery.watchConfig).thenAnswer(
      (_) => const Stream<DeliveryConfigEntity>.empty(),
    );

    final user = UserModel(
      uid: 'u1',
      name: 'Ramesh',
      email: 'ramesh@test.com',
      phone: '9876543210',
      role: UserRole.customer,
      status: UserStatus.approved,
      businessName: 'Ramesh Kirana Store',
      createdAt: DateTime(2026, 1, 1),
      address: const AddressEntity(
        street: 'Main Road',
        city: 'Pune',
        pincode: '411001',
      ),
    );
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const CheckoutScreen()),
        GoRoute(
          path: '/order-success/:orderId',
          builder: (_, _) => const Text('placed'),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(OfflineAuthRepository(user)),
          orderRepositoryProvider.overrideWithValue(orders),
          productRepositoryProvider.overrideWithValue(products),
          deliveryConfigRepositoryProvider.overrideWithValue(delivery),
          cartRepositoryProvider.overrideWithValue(
            FakeCartRepository([
              CartItemEntity(
                productId: 'p1',
                name: 'Rice',
                imageUrl: '',
                unitPrice: Money(3000),
                unit: ProductUnit.box,
                qty: 1,
              ),
            ]),
          ),
        ],
        child: MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Place Order'));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    verify(() => orders.placeOrder(any())).called(1);
    expect(find.text('placed'), findsOneWidget);
  });
}
