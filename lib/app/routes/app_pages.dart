import 'package:get/get.dart';

import '../../features/auth/auth_bindings.dart';
import '../../features/auth/views/login_screen.dart';
import '../../features/auth/views/register_screen.dart';
import '../../features/cart/cart_bindings.dart';
import '../../features/cart/views/saved_cart_details_screen.dart';
import '../../features/cart/views/saved_carts_screen.dart';
import '../../features/home/home_binding.dart';
import '../../features/home/home_screen.dart';
import '../../features/products/views/product_details_screen.dart';
import '../../features/splash/splash_screen.dart';
import 'app_routes.dart';

abstract class AppPages {
  static const _duration = Duration(milliseconds: 350);

  static final List<GetPage<dynamic>> pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
      transition: Transition.fadeIn,
      transitionDuration: _duration,
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterScreen(),
      binding: RegisterBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: _duration,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
      transitionDuration: _duration,
    ),
    GetPage(
      name: AppRoutes.productDetails,
      page: () => const ProductDetailsScreen(),
      transition: Transition.fadeIn,
      transitionDuration: _duration,
    ),
    GetPage(
      name: AppRoutes.savedCarts,
      page: () => const SavedCartsScreen(),
      binding: SavedCartsBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: _duration,
    ),
    GetPage(
      name: AppRoutes.savedCartDetails,
      page: () => const SavedCartDetailsScreen(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: _duration,
    ),
  ];
}
