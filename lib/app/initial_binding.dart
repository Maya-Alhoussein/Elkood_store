import 'package:get/get.dart';

import '../core/localization/language_service.dart';
import '../core/network/api_client.dart';
import '../core/services/auth_service.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/cart_repository.dart';
import '../data/repositories/product_repository.dart';

/// App-wide dependencies that live for the whole app lifetime.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiClient(), permanent: true);

    Get.put(AuthRepository(Get.find()), permanent: true);
    Get.put(ProductRepository(Get.find()), permanent: true);
    Get.put(CartRepository(Get.find()), permanent: true);

    Get.put(LanguageService(), permanent: true);
    Get.put(AuthService(Get.find()), permanent: true);
  }
}
