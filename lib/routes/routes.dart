import 'package:flutter/material.dart';
import 'package:quickchic/features/cart/pages/cart_page.dart';
import 'package:quickchic/features/menu/pages/menu_page.dart';
import 'package:quickchic/features/order/pages/order_success_page.dart';

class AppRoutes {
  static const String menu = '/menu';
  static const String cart = '/cart';
  static const String payment = '/payment';
  static const String orderSuccess = '/order-success';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case menu:
        return MaterialPageRoute(builder: (_) => const MenuPage());

      // case cart:
      //   return MaterialPageRoute(builder: (_) => const CartPage());

      // // case payment:
      // //   return MaterialPageRoute(builder: (_) => const PaymentPage());

      // case orderSuccess:
      //   return MaterialPageRoute(builder: (_) => const OrderSuccessPage());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Page not found"))),
        );
    }
  }
}
