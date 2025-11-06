import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/menu_provider.dart';
import '../../../../providers/cart_provider.dart';
import '../widgets/chicken_card.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final menuProvider = Provider.of<MenuProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Chicken"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: menuProvider.menu.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, childAspectRatio: 0.8,
        ),
        itemBuilder: (ctx, i) {
          final chicken = menuProvider.menu[i];
          return ChickenCard(
            chicken: chicken,
            onAddToCart: () => cartProvider.addToCart(chicken),
          );
        },
      ),
    );
  }
}
