import 'package:flutter/foundation.dart';
import 'package:quickchic/models/chicken..dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get totalPrice {
    return _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  void addToCart(Chicken chicken) {
    try {
      // Check if already in cart
      final index = _items.indexWhere((i) => i.chicken.id == chicken.id);

      if (index != -1) {
        _items[index].quantity++;
      } else {
        _items.add(CartItem(chicken: chicken));
      }

      notifyListeners();
    } catch (e) {
      if (kDebugMode) print("Error adding to cart: $e");
    }
  }

  /// ✅ REMOVE ITEM COMPLETELY
  void removeFromCart(Chicken chicken) {
    _items.removeWhere((i) => i.chicken.id == chicken.id);
    notifyListeners();
  }

  /// ✅ INCREASE QUANTITY
  void increaseQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  /// ✅ DECREASE QUANTITY (remove if 0)
  void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      removeFromCart(item.chicken);
    }
    notifyListeners();
  }

  /// ✅ CLEAR CART AFTER PAYMENT
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
