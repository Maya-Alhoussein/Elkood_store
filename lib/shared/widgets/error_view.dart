import 'package:elkood_store/common_imports.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, size: 64.w, color: AppColors.textSecondary),
            SizedBox(height: 12.h),
            CustomText(
              text: context.l10n.somethingWentWrong,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 6.h),
            CustomText(
              text: message,
              fontSize: 14.sp,
              color: AppColors.textSecondary,
              alignment: TextAlign.center,
            ),
            SizedBox(height: 20.h),
            FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size(160, 48)),
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(context.l10n.retry),
            ),
          ],
        ).animate().fadeIn(duration: 300.ms),
      ),
    );
  }
}
