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
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                AuthHeader(
                  title: l10n.welcomeBack,
                  subtitle: l10n.loginSubtitle,
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 12.h),
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ...<Widget>[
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
                                SizedBox(height: 6.h),
                                Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: TextButton(
                                    onPressed: controller.fillDemoAccount,
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 4.w,
                                        vertical: 8.h,
                                      ),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.bolt_rounded,
                                          size: 18.sp,
                                          color: AppColors.accent,
                                        ),
                                        Text(
                                          l10n.useDemoAccount,
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            height: 1.2,
                                          ),
                                        ),
                                      ],
                                    ),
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
                              ]
                              .animate(interval: 60.ms)
                              .fadeIn(duration: 350.ms)
                              .slideY(begin: 0.15, curve: Curves.easeOut),
                          const Spacer(),
                          SizedBox(height: 24.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomText(
                                text: l10n.noAccount,
                                fontSize: 14.sp,
                                color: AppColors.textSecondary,
                              ),
                              TextButton(
                                onPressed: () =>
                                    Get.toNamed(AppRoutes.register),
                                child: Text(l10n.createAccount),
                              ),
                            ],
                          ).animate().fadeIn(delay: 300.ms),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
