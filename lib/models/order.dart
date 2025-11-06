import 'cart_item.dart';

class Order {
  final List<CartItem> items;
  final double totalAmount;
  final DateTime dateTime;

  Order({
    required this.items,
    required this.totalAmount,
    required this.dateTime,
  });
}
