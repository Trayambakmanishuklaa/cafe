import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../app/core/storage/storage_service.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(seconds: 1));
    final storage = Get.find<StorageService>();
    final token = await storage.getToken();
    final userRaw = storage.getUserRaw();

    if ((token != null && token.isNotEmpty) || (userRaw != null && userRaw.isNotEmpty)) {
      Get.offAllNamed(AppRoutes.NAVIGATION);
    } else if (!storage.isOnboardingCompleted()) {
      Get.offAllNamed(AppRoutes.ONBOARDING);
    } else {
      Get.offAllNamed(AppRoutes.LOGIN);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.secondary, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(60),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/logo.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "SHUBH'S CAFE",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: AppColors.secondary,
                letterSpacing: 2.0,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tea • Coffee • Buns • Burgers',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.secondaryLight,
              ),
            ),
            const SizedBox(height: 48),
            SizedBox(
              height: 100,
              width: 100,
              child: Lottie.asset(
                'assets/animations/tea.json',
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
