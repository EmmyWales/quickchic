import 'package:flutter/material.dart';
import 'package:quickchic/core/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Preload logo so it displays instantly
    precacheImage(const AssetImage("assets/logo.png"), context);
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.of(context).pushReplacementNamed('/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(height: 200, child: Image.asset("assets/logo.png")),
            // const Icon(
            //   Icons.lunch_dining,
            //   size: 100,
            //   color: AppColors.lightCream,
            // ),
            const SizedBox(height: 24),
            Text(
              'Quick Chic',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
                // shadows: [
                //   Shadow(
                //     blurRadius: 10.0,
                //     color: Colors.white.withOpacity(0.3),
                //     offset: const Offset(3.0, 3.0),
                //   ),
                // ],
              ),
            ),
            const SizedBox(height: 16),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
