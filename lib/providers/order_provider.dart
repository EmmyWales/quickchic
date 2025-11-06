import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  void addOrder(List<CartItem> cartItems, double total) {
    _orders.insert(
      0,
      Order(
        items: cartItems,
        totalAmount: total,
        dateTime: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}
