import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quickchic/screen/onboarding.dart';
import 'package:quickchic/screen/splashscreen.dart';
import 'core/constants/app_themes.dart';
import 'providers/cart_provider.dart';
import 'providers/menu_provider.dart';
import 'providers/order_provider.dart';
import 'providers/map_provider.dart';
import 'features/menu/pages/menu_page.dart';
import 'features/cart/pages/cart_page.dart';
import 'features/order/pages/order_success_page.dart';
import 'features/map/pages/map_tracking_page.dart';

void main() {
  runApp(const ChickenApp());
}

class ChickenApp extends StatelessWidget {
  const ChickenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MenuProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        // ChangeNotifierProvider(create: (_) => MapProvider()),
      ],
      child: MaterialApp(
        title: 'Chicken Order App',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/onboarding': (context) => const OnboardingScreen(),
          '/menu': (_) => const MenuPage(),
          // '/cart': (_) => const CartPage(),
          // '/success': (_) => const OrderSuccessPage(),
          // '/map': (_) => const MapTrackingPage(),
        },
      ),
    );
  }
}
