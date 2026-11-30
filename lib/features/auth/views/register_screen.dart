import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/validators.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/primary_button.dart';
import '../controllers/register_controller.dart';
import '../widgets/auth_header.dart';

class RegisterScreen extends GetView<RegisterController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final validators = Validators(l10n);
    final gap = SizedBox(height: 14.h);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AuthHeader(
              title: l10n.createAccount,
              subtitle: l10n.registerSubtitle,
              showBack: true,
            ),
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children:
                      [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: AppTextField(
                                    controller: controller.firstNameController,
                                    label: l10n.firstName,
                                    icon: Icons.badge_outlined,
                                    validator: validators.required,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: AppTextField(
                                    controller: controller.lastNameController,
                                    label: l10n.lastName,
                                    icon: Icons.badge_outlined,
                                    validator: validators.required,
                                  ),
                                ),
                              ],
                            ),
                            gap,
                            AppTextField(
                              controller: controller.usernameController,
                              label: l10n.username,
                              icon: Icons.person_outline_rounded,
                              validator: validators.username,
                            ),
                            gap,
                            AppTextField(
                              controller: controller.emailController,
                              label: l10n.email,
                              icon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              validator: validators.email,
                            ),
                            gap,
                            AppTextField(
                              controller: controller.phoneController,
                              label: l10n.phone,
                              icon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              validator: validators.phone,
                            ),
                            gap,
                            AppTextField(
                              controller: controller.passwordController,
                              label: l10n.password,
                              icon: Icons.lock_outline_rounded,
                              isPassword: true,
                              validator: validators.password,
                            ),
                            gap,
                            AppTextField(
                              controller: controller.confirmPasswordController,
                              label: l10n.confirmPassword,
                              icon: Icons.lock_outline_rounded,
                              isPassword: true,
                              textInputAction: TextInputAction.done,
                              validator: validators.confirmPassword(
                                () => controller.passwordController.text,
                              ),
                              onSubmitted: (_) => controller.register(),
                            ),
                            SizedBox(height: 24.h),
                            Obx(
                              () => PrimaryButton(
                                label: l10n.register,
                                isLoading: controller.isLoading.value,
                                onPressed: controller.register,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: l10n.haveAccount,
                                  fontSize: 14.sp,
                                  color: AppColors.textSecondary,
                                ),
                                TextButton(
                                  onPressed: Get.back,
                                  child: Text(l10n.login),
                                ),
                              ],
                            ),
                          ]
                          .animate(interval: 50.ms)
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
