import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/primary_button.dart';
import '../controllers/login_controller.dart';
import '../widgets/auth_header.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final validators = Validators(l10n);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthHeader(title: l10n.welcomeBack, subtitle: l10n.loginSubtitle),
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      controller: controller.usernameController,
                      label: l10n.username,
                      icon: Icons.person_outline_rounded,
                      validator: validators.required,
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(
                      controller: controller.passwordController,
                      label: l10n.password,
                      icon: Icons.lock_outline_rounded,
                      isPassword: true,
                      validator: validators.required,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => controller.login(),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton.icon(
                        onPressed: controller.fillDemoAccount,
                        icon: const Icon(Icons.bolt_rounded, size: 18),
                        label: Text(l10n.useDemoAccount),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Obx(
                      () => PrimaryButton(
                        label: l10n.login,
                        isLoading: controller.isLoading.value,
                        onPressed: controller.login,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: l10n.noAccount,
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                        TextButton(
                          onPressed: () => Get.toNamed(AppRoutes.register),
                          child: Text(l10n.createAccount),
                        ),
                      ],
                    ),
                  ]
                      .animate(interval: 60.ms)
                      .fadeIn(duration: 350.ms)
                      .slideY(begin: 0.15, curve: Curves.easeOut),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
