import 'dart:async';

class PaymentHelper {
  Future<bool> processPayment(double amount) async {
    await Future.delayed(const Duration(seconds: 2));
    // Simulate success (or integrate Stripe here)
    return true;
  }
}
