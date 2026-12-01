import '../../entities/order_item_entity.dart';
import '../../repositories/product_repository.dart';

/// Moves stock for every line of an order in one atomic step: [direction] -1
/// takes it (order placed), +1 puts it back (order cancelled). See
/// [ProductRepository.adjustStock] for [requireAll].
///
/// ponytail: orders placed before stock tracking existed never took stock, so
/// an admin cancelling one of those adds a little back.
Future<void> adjustStockForItems(
  ProductRepository products,
  List<OrderItemEntity> items, {
  required int direction,
  bool requireAll = false,
}) {
  final deltas = <String, double>{};
  for (final item in items) {
    deltas[item.productId] =
        (deltas[item.productId] ?? 0) + direction * item.stockQty;
  }
  return products.adjustStock(deltas, requireAll: requireAll);
}

/// [adjustStockForItems] for callers whose own write is the source of truth (a
/// saved status change, or an order that failed to save): a stock failure
/// there must not replace the real outcome.
/// ponytail: the failure is dropped silently — the domain layer has no
/// logger; surface it once stock moves server-side.
Future<void> adjustStockBestEffort(
  ProductRepository products,
  List<OrderItemEntity> items, {
  required int direction,
}) async {
  try {
    await adjustStockForItems(products, items, direction: direction);
  } catch (_) {}
}
