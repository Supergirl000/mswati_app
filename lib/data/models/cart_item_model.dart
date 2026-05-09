import 'product_model.dart';

class CartItemModel {
  final ProductModel product;
  final int qty;

  const CartItemModel({
    required this.product,
    required this.qty,
  });

  CartItemModel copyWith({int? qty}) {
    return CartItemModel(product: product, qty: qty ?? this.qty);
  }
}
