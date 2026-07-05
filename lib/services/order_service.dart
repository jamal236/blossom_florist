import '../models/flower.dart';

class OrderItem {
  final Flower flower;
  final int quantity;

  OrderItem({
    required this.flower,
    required this.quantity,
  });
}

class Order {
  final List<OrderItem> items;
  final double total;
  final DateTime date;

  Order({
    required this.items,
    required this.total,
    required this.date,
  });
}

class OrderService {
  OrderService._internal();

  static final OrderService instance =
      OrderService._internal();

  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  void addOrder(Order order) {
    _orders.insert(0, order);
  }
}