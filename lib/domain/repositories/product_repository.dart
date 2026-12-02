import '../entities/product_entity.dart';

abstract class ProductRepository {
  Stream<List<ProductEntity>> watchProducts({String? categoryId});

  /// Admin-side listing — includes inactive products, which [watchProducts]
  /// filters out for retailer browsing.
  Stream<List<ProductEntity>> watchAllProducts();

  Future<List<ProductEntity>> searchProducts(String query);

  Future<ProductEntity?> getProductById(String productId);

  Future<void> createProduct(ProductEntity product);

  Future<void> updateProduct(ProductEntity product);

  Future<void> deleteProduct(String productId);

  /// Adds each delta (by product id, negative = take) to stock in one atomic
  /// step. With [requireAll], throws `InsufficientStockException` and changes
  /// nothing if any product is missing or would go below zero; without it,
  /// missing products are skipped and stock is clamped at zero.
  Future<void> adjustStock(
    Map<String, double> deltas, {
    bool requireAll = false,
  });
}
