class OrderItemModel {
  final String productId;
  final String name;
  final int price;
  final int qty;

  const OrderItemModel({
    required this.productId,
    required this.name,
    required this.price,
    required this.qty,
  });

  int get lineTotal => price * qty;
}
