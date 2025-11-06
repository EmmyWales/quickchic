import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/cart_provider.dart';
import '../../../../providers/order_provider.dart';
import '../widgets/cart_item_tile.dart';
import '../../order/widgets/payment_button.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final orders = Provider.of<OrderProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Your Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: cart.items.values.map((item) {
                return CartItemTile(cartItem: item);
              }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                 Text("10",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                // Text("Total: £${cart.totalAmount.toStringAsFixed(2)}",
                //     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                PaymentButton(
                  //amount: cart.totalAmount,
                  amount: 10,
                  onPaymentSuccess: () {
                    // orders.addOrder(cart.items.values.toList(), cart.totalAmount);
                    // cart.clear();
                    Navigator.pushNamed(context, '/success');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
