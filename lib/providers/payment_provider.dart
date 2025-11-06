import 'package:flutter/material.dart';
import '../../core/utils/payment_helper.dart';

class PaymentProvider with ChangeNotifier {
  final _helper = PaymentHelper();
  bool _isPaying = false;
  bool _paymentSuccess = false;

  bool get isPaying => _isPaying;
  bool get paymentSuccess => _paymentSuccess;

  Future<void> makePayment(double amount) async {
    _isPaying = true;
    notifyListeners();

    final success = await _helper.processPayment(amount);
    _paymentSuccess = success;
    _isPaying = false;

    notifyListeners();
  }
}
