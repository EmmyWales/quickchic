import 'package:flutter/material.dart';
import 'package:quickchic/models/chicken..dart';


class ChickenCard extends StatelessWidget {
  final Chicken chicken;
  final VoidCallback onAddToCart;

  const ChickenCard({super.key, required this.chicken, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(chicken.image, fit: BoxFit.cover),
            ),
          ),
          Text(chicken.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text("£${chicken.price.toStringAsFixed(2)}"),
          TextButton.icon(
            onPressed: onAddToCart,
            icon: const Icon(Icons.add_shopping_cart, color: Colors.red),
            label: const Text("Add", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
