import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/cart_item_model.dart';
import '../data/models/product_model.dart';

class CartState {
  final List<CartItemModel> items;

  const CartState({required this.items});

  int get totalItems => items.fold(0, (sum, i) => sum + i.qty);

  int get totalAmount =>
      items.fold(0, (sum, i) => sum + (i.product.price * i.qty));
}

class CartController extends StateNotifier<CartState> {
  CartController() : super(const CartState(items: []));

  void add(ProductModel product) {
    final idx = state.items.indexWhere((i) => i.product.id == product.id);

    if (idx == -1) {
      state = CartState(items: [...state.items, CartItemModel(product: product, qty: 1)]);
      return;
    }

    final updated = [...state.items];
    final current = updated[idx];
    updated[idx] = current.copyWith(qty: current.qty + 1);
    state = CartState(items: updated);
  }

  void increment(String productId) {
    final updated = state.items.map((i) {
      if (i.product.id != productId) return i;
      return i.copyWith(qty: i.qty + 1);
    }).toList();

    state = CartState(items: updated);
  }

  void decrement(String productId) {
    final updated = <CartItemModel>[];

    for (final i in state.items) {
      if (i.product.id != productId) {
        updated.add(i);
        continue;
      }

      final newQty = i.qty - 1;
      if (newQty > 0) updated.add(i.copyWith(qty: newQty));
      // si newQty == 0 => on retire l'article du panier
    }

    state = CartState(items: updated);
  }

  void remove(String productId) {
    state = CartState(
      items: state.items.where((i) => i.product.id != productId).toList(),
    );
  }

  void clear() {
    state = const CartState(items: []);
  }
}

final cartProvider = StateNotifierProvider<CartController, CartState>((ref) {
  return CartController();
});
