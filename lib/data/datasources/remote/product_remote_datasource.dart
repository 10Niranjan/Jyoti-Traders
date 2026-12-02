import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/constants/firestore_paths.dart';
import '../../../core/constants/hive_keys.dart';
import '../../../core/network/firebase_mode.dart';
import '../../../core/utils/app_logger.dart';
import '../../../domain/exceptions/domain_exceptions.dart';
import '../../models/product_model.dart';

/// Firestore CRUD for products, with a Hive-simulation fallback while
/// Firebase is still on placeholder credentials.
///
/// Search is a client-side substring filter in both modes — the catalog is
/// small (dozens to a couple hundred SKUs per PRD §5), so a hosted search
/// index (Algolia etc.) would be over-engineering at this scale.
class ProductRemoteDatasource {
  FirebaseFirestore? _firestore;
  final Box _catalogBox;
  bool _useMock = false;
  final _controller = StreamController<List<ProductModel>>.broadcast();

  ProductRemoteDatasource({FirebaseFirestore? firestore, required Box catalogBox})
      : _catalogBox = catalogBox {
    _init(firestore);
  }

  void _init(FirebaseFirestore? firestore) {
    try {
      _firestore = firestore ?? FirebaseFirestore.instance;
      _useMock = isFirebasePlaceholder(_firestore!.app);
    } catch (e) {
      _useMock = true;
      logWarning('ProductRemoteDatasource: Firestore unavailable, using simulation mode', e);
    }
  }

  CollectionReference<ProductModel> get _collection => _firestore!
      .collection(FirestorePaths.products)
      .withConverter<ProductModel>(
        fromFirestore: (snap, _) => ProductModel.fromFirestore(snap),
        toFirestore: (model, _) => model.toFirestore(),
      );

  Stream<List<ProductModel>> watchProducts({String? categoryId}) {
    if (_useMock) {
      return () async* {
        yield _filterForBrowsing(_readAllSimulated(), categoryId);
        yield* _controller.stream.map((list) => _filterForBrowsing(list, categoryId));
      }();
    }

    Query<ProductModel> query = _collection.where('isActive', isEqualTo: true);
    if (categoryId != null) {
      query = query.where('categoryId', isEqualTo: categoryId);
    }
    return query.limit(200).snapshots().map((snap) => snap.docs.map((d) => d.data()).toList());
  }

  /// Admin-side product list — unlike [watchProducts], this deliberately
  /// does **not** filter on `isActive`, so the admin can still see (and
  /// re-activate) products they've deactivated.
  Stream<List<ProductModel>> watchAllProducts() {
    if (_useMock) {
      return () async* {
        yield _readAllSimulated();
        yield* _controller.stream;
      }();
    }
    return _collection.limit(200).snapshots().map((snap) => snap.docs.map((d) => d.data()).toList());
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    final lowerQuery = query.trim().toLowerCase();
    if (lowerQuery.isEmpty) return [];

    final List<ProductModel> browsableProducts;
    if (_useMock) {
      browsableProducts = _filterForBrowsing(_readAllSimulated(), null);
    } else {
      final snap = await _collection.where('isActive', isEqualTo: true).limit(200).get();
      browsableProducts = snap.docs.map((d) => d.data()).toList();
    }
    return browsableProducts.where((p) => p.name.toLowerCase().contains(lowerQuery)).toList();
  }

  Future<ProductModel?> getProductById(String productId) async {
    if (_useMock) {
      final list = _readAllSimulated();
      final idx = list.indexWhere((p) => p.id == productId);
      return idx == -1 ? null : list[idx];
    }
    final doc = await _collection.doc(productId).get();
    return doc.data();
  }

  Future<void> createProduct(ProductModel product) async {
    if (_useMock) {
      final list = _readAllSimulated()..add(product);
      await _saveSimulated(list);
      return;
    }
    await _collection.doc(product.id).set(product);
  }

  Future<void> updateProduct(ProductModel product) async {
    if (_useMock) {
      final list = _readAllSimulated();
      final idx = list.indexWhere((p) => p.id == product.id);
      if (idx != -1) list[idx] = product;
      await _saveSimulated(list);
      return;
    }
    await _collection.doc(product.id).set(product, SetOptions(merge: true));
  }

  /// Backs `ProductRepository.adjustStock`. A transaction, so two phones
  /// checking out the last units can't both pass. It also needs a connection,
  /// so an offline checkout fails here instead of waiting forever.
  Future<void> adjustStock(
    Map<String, double> deltas, {
    required bool requireAll,
  }) async {
    if (_useMock) {
      // No await between the read and the write, so nothing can interleave.
      final list = _readAllSimulated();
      for (final MapEntry(key: id, value: delta) in deltas.entries) {
        final i = list.indexWhere((p) => p.id == id);
        final (:stock, :shortage) = _nextStock(
          i == -1 ? null : list[i],
          delta,
          requireAll,
        );
        if (shortage != null) throw shortage;
        if (stock != null) {
          list[i] = ProductModel.fromJson({...list[i].toJson(), 'stock': stock});
        }
      }
      await _saveSimulated(list);
      return;
    }
    // Return any shortage instead of throwing inside runTransaction: throwing
    // across cloud_firestore's Android Pigeon/MethodChannel can race with retry
    // events and surface as [cloud_firestore/unknown] or a double-completed Future.
    final shortage = await _firestore!.runTransaction<InsufficientStockException?>((
      tx,
    ) async {
      // Firestore requires every read before the first write.
      final next = <String, double>{};
      for (final MapEntry(key: id, value: delta) in deltas.entries) {
        final snap = await tx.get(_collection.doc(id));
        final (:stock, :shortage) = _nextStock(
          snap.exists ? snap.data() : null,
          delta,
          requireAll,
        );
        if (shortage != null) return shortage;
        if (stock != null) next[id] = stock;
      }
      for (final MapEntry(key: id, value: stock) in next.entries) {
        tx.update(_collection.doc(id), {
          'stock': stock,
          'updatedAt': DateTime.now(),
        });
      }
      return null;
    });
    if (shortage != null) throw shortage;
  }

  /// Rounded to whole grams so repeated part-kilo orders can't drift. A null
  /// [stock] means there is no product to adjust; [shortage] is non-null when
  /// [requireAll] is true and stock cannot cover [delta].
  ({double? stock, InsufficientStockException? shortage}) _nextStock(
    ProductModel? product,
    double delta,
    bool requireAll,
  ) {
    if (product == null) {
      return (
        stock: null,
        shortage: requireAll ? InsufficientStockException(productName: '') : null,
      );
    }
    final next = ((product.stock + delta) * 1000).round() / 1000;
    if (next >= 0) return (stock: next, shortage: null);
    if (requireAll) {
      final entity = product.toEntity();
      return (
        stock: null,
        shortage: InsufficientStockException(
          productName: entity.name,
          available: entity.isInStock ? entity.labelForQty(entity.maxQty) : null,
        ),
      );
    }
    return (stock: 0, shortage: null);
  }

  Future<void> deleteProduct(String productId) async {
    if (_useMock) {
      final list = _readAllSimulated()..removeWhere((p) => p.id == productId);
      await _saveSimulated(list);
      return;
    }
    await _collection.doc(productId).delete();
  }

  /// Applies the same "browsable" rules real Firestore queries enforce
  /// (`isActive == true`, optional `categoryId` filter) to the simulated list.
  List<ProductModel> _filterForBrowsing(List<ProductModel> list, String? categoryId) {
    return list
        .where((p) => p.isActive)
        .where((p) => categoryId == null || p.categoryId == categoryId)
        .toList();
  }

  /// Unfiltered — includes inactive products, since this is also the
  /// read-before-mutate base for create/update/delete. Filtering happens at
  /// the browsing call sites above, not here, or a deactivated product would
  /// be silently dropped from storage on the next write.
  List<ProductModel> _readAllSimulated() {
    final List<dynamic> raw = _catalogBox.get(HiveKeys.simulatedProducts, defaultValue: []);
    return raw
        .map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> _saveSimulated(List<ProductModel> list) async {
    await _catalogBox.put(
      HiveKeys.simulatedProducts,
      list.map((p) => p.toJson()).toList(),
    );
    _controller.add(list);
  }
}
