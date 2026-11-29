import 'package:get/get.dart';

import 'controllers/saved_carts_controller.dart';

class SavedCartsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SavedCartsController(Get.find(), Get.find(), Get.find()));
  }
}
