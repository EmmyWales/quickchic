import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PaymentSuccessAnim extends StatelessWidget {
  final bool isComplete;

  const PaymentSuccessAnim({super.key, required this.isComplete});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(
        isComplete
            ? 'assets/animations/egg_to_chicken.json'
            : 'assets/animations/egg_idle.json',
        repeat: false,
      ),
    );
  }
}
