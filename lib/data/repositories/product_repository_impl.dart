import 'dart:async';

import '../../domain/entities/category_entity.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/local/product_local_datasource.dart';
import '../datasources/remote/product_remote_datasource.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDatasource _remote;
  final ProductLocalDatasource _local;
  final CategoryRepository _categories;

  ProductRepositoryImpl(this._remote, this._local, this._categories);

  /// Retailer browsing: active products whose category is also active.
  /// Turning a category off must hide its products everywhere (listings,
  /// search, wishlist, Buy Again), not just its tile — e.g. a category
  /// Play policy doesn't allow. Re-emits when either side changes.
  @override
  Stream<List<ProductEntity>> watchProducts({String? categoryId}) {
    List<ProductEntity>? products;
    Set<String>? hidden;
    final subs = <StreamSubscription<dynamic>>[];
    late final StreamController<List<ProductEntity>> out;
    void emit() {
      if (products == null || hidden == null) return;
      out.add(products!.where((p) => !hidden!.contains(p.categoryId)).toList());
    }

    out = StreamController<List<ProductEntity>>(
      onListen: () {
        subs.add(_remote.watchProducts(categoryId: categoryId).listen((list) {
          // Offline catalog cache — the same products browsing sees.
          if (categoryId == null) _local.cacheCatalog(list);
          products = list.map((m) => m.toEntity()).toList();
          emit();
        }, onError: out.addError));
        subs.add(_categories.watchCategories().listen((cats) {
          hidden = _inactiveIds(cats);
          emit();
        }, onError: out.addError));
      },
      onCancel: () => Future.wait(subs.map((s) => s.cancel())),
    );
    return out.stream;
  }

  static Set<String> _inactiveIds(List<CategoryEntity> cats) =>
      {for (final c in cats) if (!c.isActive) c.id};

  @override
  Stream<List<ProductEntity>> watchAllProducts() {
    // Deliberately not cached to `_local` — that cache backs retailer
    // offline browsing, which must not see inactive products.
    return _remote.watchAllProducts().map((list) => list.map((m) => m.toEntity()).toList());
  }

  @override
  Future<List<ProductEntity>> searchProducts(String query) async {
    final results = await _remote.searchProducts(query);
    final hidden = _inactiveIds(await _categories.watchCategories().first);
    return results
        .map((m) => m.toEntity())
        .where((p) => !hidden.contains(p.categoryId))
        .toList();
  }

  @override
  Future<ProductEntity?> getProductById(String productId) async {
    final model = await _remote.getProductById(productId);
    return model?.toEntity();
  }

  @override
  Future<void> createProduct(ProductEntity product) {
    return _remote.createProduct(ProductModel.fromEntity(product));
  }

  @override
  Future<void> updateProduct(ProductEntity product) {
    return _remote.updateProduct(ProductModel.fromEntity(product));
  }

  @override
  Future<void> adjustStock(
    Map<String, double> deltas, {
    bool requireAll = false,
  }) {
    return _remote.adjustStock(deltas, requireAll: requireAll);
  }

  @override
  Future<void> deleteProduct(String productId) {
    return _remote.deleteProduct(productId);
  }
}
