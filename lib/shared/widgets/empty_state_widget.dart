import 'package:elkood_store/common_imports.dart';
import 'package:lottie/lottie.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              'assets/lottie/empty_state.json',
              width: 200.w,
              height: 200.w,
              fit: BoxFit.contain,
            ),
            CustomText(
              text: title,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              alignment: TextAlign.center,
            ),
            if (subtitle != null) ...[
              SizedBox(height: 6.h),
              CustomText(
                text: subtitle!,
                fontSize: 14.sp,
                color: AppColors.textSecondary,
                alignment: TextAlign.center,
              ),
            ],
            if (actionLabel != null) ...[
              SizedBox(height: 20.h),
              OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),
      ),
    );
  }
}
