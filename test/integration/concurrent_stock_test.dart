import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:traders_retailer/data/datasources/local/product_local_datasource.dart';
import 'package:traders_retailer/data/datasources/remote/category_remote_datasource.dart';
import 'package:traders_retailer/data/datasources/remote/order_remote_datasource.dart';
import 'package:traders_retailer/data/datasources/remote/product_remote_datasource.dart';
import 'package:traders_retailer/data/repositories/category_repository_impl.dart';
import 'package:traders_retailer/data/repositories/order_repository_impl.dart';
import 'package:traders_retailer/data/repositories/product_repository_impl.dart';
import 'package:traders_retailer/domain/entities/address_entity.dart';
import 'package:traders_retailer/domain/entities/order_entity.dart';
import 'package:traders_retailer/domain/entities/order_item_entity.dart';
import 'package:traders_retailer/domain/entities/product_entity.dart';
import 'package:traders_retailer/domain/exceptions/domain_exceptions.dart';
import 'package:traders_retailer/domain/usecases/order/place_order_usecase.dart';
import 'package:traders_retailer/domain/value_objects/money.dart';

void main() {
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('jk_concurrent');
    Hive.init(dir.path);
  });

  tearDown(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  test('two checkouts for the last units: only one order is placed', () async {
    final catalog = await Hive.openBox('catalog');
    final orders = await Hive.openBox('orders');
    final products = ProductRepositoryImpl(
      ProductRemoteDatasource(catalogBox: catalog),
      ProductLocalDatasource(catalogBox: catalog),
      CategoryRepositoryImpl(CategoryRemoteDatasource(catalogBox: catalog)),
    );
    final orderRepo = OrderRepositoryImpl(
      OrderRemoteDatasource(ordersBox: orders),
    );
    await products.createProduct(
      ProductEntity(
        id: 'p1',
        name: 'Rice 25kg',
        categoryId: 'c1',
        imageUrl: '',
        price: Money(1000),
        unit: ProductUnit.box,
        stock: 3,
        isActive: true,
      ),
    );
    OrderEntity order(String id) => OrderEntity(
      id: id,
      userId: 'u_$id',
      shopName: 'Shop $id',
      items: [
        OrderItemEntity(
          productId: 'p1',
          name: 'Rice 25kg',
          qty: 3,
          unitPrice: Money(1000),
        ),
      ],
      subtotal: Money(3000),
      deliveryCharge: Money(0),
      paymentMethod: PaymentMethod.cod,
      paymentStatus: PaymentStatus.pending,
      orderStatus: OrderStatus.pending,
      deliveryAddress: const AddressEntity(
        street: 'Main Rd',
        city: 'Pune',
        pincode: '411001',
      ),
      createdAt: DateTime(2026, 12, 1),
    );

    final useCase = PlaceOrderUseCase(orderRepo, products);
    Future<Object?> attempt(String id) =>
        useCase(order(id)).then<Object?>((_) => null, onError: (Object e) => e);
    final results = await Future.wait([attempt('a'), attempt('b')]);

    expect(results.whereType<InsufficientStockException>(), hasLength(1));
    expect(await orderRepo.watchAllOrders().first, hasLength(1));
    expect((await products.getProductById('p1'))!.stock, 0);
  });
}
