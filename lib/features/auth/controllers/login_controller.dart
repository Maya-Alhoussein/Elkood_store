import 'package:elkood_store/common_imports.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';

class LoginController extends GetxController {
  LoginController(this._auth);

  final AuthService _auth;

  /// A user that exists on fakestoreapi.com, offered for quick testing.
  static const _demoUsername = 'mor_2314';
  static const _demoPassword = '83r5^_';

  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  void fillDemoAccount() {
    usernameController.text = _demoUsername;
    passwordController.text = _demoPassword;
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;
    FocusManager.instance.primaryFocus?.unfocus();

    isLoading.value = true;
    try {
      await _auth.login(
        usernameController.text.trim(),
        passwordController.text,
      );
      Get.offAllNamed(AppRoutes.home);
    } on ApiException catch (e) {
      AppSnackbar.error(e.localizedMessage(appL10n));
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
