import 'package:flutter/material.dart';

class PaymentButton extends StatelessWidget {
  final double amount;
  final VoidCallback onPaymentSuccess;

  const PaymentButton({super.key, required this.amount, required this.onPaymentSuccess});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Demo payment (mock)
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Payment Successful!")),
        );
        onPaymentSuccess();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        minimumSize: const Size(double.infinity, 48),
      ),
      child: Text("Pay £${amount.toStringAsFixed(2)}"),
    );
  }
}
