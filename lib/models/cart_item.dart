import 'package:quickchic/models/chicken..dart';


class CartItem {
  final Chicken chicken;
  int quantity;

  CartItem({required this.chicken, this.quantity = 1});

  double get totalPrice => chicken.price * quantity;
}
