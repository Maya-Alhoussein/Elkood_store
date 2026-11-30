import 'package:elkood_store/common_imports.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';

class RegisterController extends GetxController {
  RegisterController(this._auth);

  final AuthService _auth;

  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;

  Future<void> register() async {
    if (!formKey.currentState!.validate()) return;
    FocusManager.instance.primaryFocus?.unfocus();

    isLoading.value = true;
    try {
      await _auth.register(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        username: usernameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: passwordController.text,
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
    for (final c in [
      firstNameController,
      lastNameController,
      usernameController,
      emailController,
      phoneController,
      passwordController,
      confirmPasswordController,
    ]) {
      c.dispose();
    }
    super.onClose();
  }
}
