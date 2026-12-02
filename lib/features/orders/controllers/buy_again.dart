import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/repository_providers.dart';
import '../../../domain/entities/cart_item_entity.dart';
import '../../../domain/entities/order_entity.dart';
import '../../cart/controllers/cart_controller.dart';

class BuyAgainResult {
  final int added;
  final int unavailable;

  const BuyAgainResult({required this.added, required this.unavailable});
}

/// Re-adds every line of [order] to the cart, re-priced off the *live*
/// product (never the order's frozen price — a reorder is a new cart line,
/// not a copy of an old invoice). Shared by `OrderDetailScreen`'s action row
/// and `OrderHistoryScreen`'s per-row reorder button so this repricing logic
/// only lives in one place.
Future<BuyAgainResult> buyAgainItems(WidgetRef ref, OrderEntity order) async {
  final productRepo = ref.read(productRepositoryProvider);
  final cart = ref.read(cartControllerProvider.notifier);
  var added = 0;
  var unavailable = 0;

  // What retailers can browse right now (active product, active category).
  final browsable = {
    for (final p in await productRepo.watchProducts().first) p.id: p,
  };
  for (final item in order.items) {
    final product = browsable[item.productId];
    if (product == null || !product.isInStock) {
      unavailable++;
      continue;
    }
    // addItem adds on top of any line already in the cart, so cap at what's
    // left after it — never more than is in stock.
    final remaining =
        product.maxQty - ref.read(cartControllerProvider).qtyFor(product.id);
    final qty = item.qty > remaining ? remaining : item.qty;
    if (qty <= 0) {
      added++; // already in the cart at the most stock allows
      continue;
    }
    await cart.addItem(
      CartItemEntity(
        productId: product.id,
        name: product.name,
        imageUrl: product.imageUrl,
        unitPrice: product.price,
        unit: product.unit,
        qty: qty,
        rateSlabs: product.rateSlabs,
      ),
    );
    added++;
  }

  return BuyAgainResult(added: added, unavailable: unavailable);
}
