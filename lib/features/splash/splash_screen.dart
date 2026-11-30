import 'package:elkood_store/common_imports.dart';
import 'package:flutter/services.dart';

import '../../core/services/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2200), () {
      final loggedIn = Get.find<AuthService>().isLoggedIn;
      Get.offAllNamed(loggedIn ? AppRoutes.home : AppRoutes.login);
    });
  }

  static const double _logoSize = 124;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(gradient: AppColors.brandGradient),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: _logoSize,
                height: _logoSize,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shopping_bag_rounded,
                  size: 72,
                  color: Colors.white,
                ),
              )
                  .animate()
                  .scaleXY(
                    begin: 1,
                    end: 1.08,
                    duration: 350.ms,
                    curve: Curves.easeOut,
                  )
                  .then()
                  .scaleXY(begin: 1.08, end: 1, curve: Curves.easeIn)
                  .then()
                  .shake(hz: 3, rotation: 0.05, duration: 500.ms),
              Transform.translate(
                offset: const Offset(0, _logoSize / 2 + 90),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      text: context.l10n.appTitle,
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    )
                        .animate(delay: 400.ms)
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: 0.4, curve: Curves.easeOut),
                    SizedBox(height: 32.h),
                    const SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    ).animate(delay: 900.ms).fadeIn(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
