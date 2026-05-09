import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/order_model.dart';
import '../data/models/order_item_model.dart';

class OrdersState {
  final List<OrderModel> orders;

  const OrdersState({required this.orders});
}

class OrdersController extends StateNotifier<OrdersState> {
  OrdersController() : super(const OrdersState(orders: []));

  void addOrder(OrderModel order) {
    // On met la plus récente en haut
    state = OrdersState(orders: [order, ...state.orders]);
  }

  // Plus tard: update status, cancel, etc.
  void clearAll() {
    state = const OrdersState(orders: []);
  }
}

final ordersProvider =
    StateNotifierProvider<OrdersController, OrdersState>((ref) {
  return OrdersController();
});

// Helper provider : liste simple
final ordersListProvider = Provider<List<OrderModel>>((ref) {
  return ref.watch(ordersProvider).orders;
});
