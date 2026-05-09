import 'order_item_model.dart';

enum OrderStatus { pending, confirmed, delivered, cancelled }
enum PaymentMethod { cod, lumicash }

enum PaymentStatus { unpaid, declared, paid }

class DeliveryAddress {
  final String commune;
  final String zone;
  final String details;

  const DeliveryAddress({
    required this.commune,
    required this.zone,
    required this.details,
  });

  @override
  String toString() {
    final d = details.trim().isEmpty ? '' : ' — $details';
    return '$commune, $zone$d';
  }
}

class OrderModel {
  final String id;
  final List<OrderItemModel> items;
  final int totalAmount;

  final DeliveryAddress address;

  final PaymentMethod paymentMethod;
  final PaymentStatus paymentStatus;

  final OrderStatus status;

  final DateTime createdAt;

  const OrderModel({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.address,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.status,
    required this.createdAt,
  });
}
