import 'package:get/get.dart';

import '../cart/controllers/cart_controller.dart';
import '../products/controllers/products_controller.dart';
import '../profile/controllers/profile_controller.dart';
import 'home_controller.dart';

/// Controllers of the main tabs. They are disposed with the home route, so a
/// new login always starts with fresh, user-specific state.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(HomeController.new);
    Get.lazyPut(() => ProductsController(Get.find()));
    Get.lazyPut(() => CartController(Get.find(), Get.find()));
    Get.lazyPut(() => ProfileController(Get.find()));
  }
}
