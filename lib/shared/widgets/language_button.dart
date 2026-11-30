import 'package:elkood_store/common_imports.dart';

import '../../core/localization/language_service.dart';

/// Toggles between English and Arabic.
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    final service = Get.find<LanguageService>();
    final foreground = color ?? AppColors.textPrimary;

    return Material(
      color: foreground.withValues(alpha: 0.15),
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: service.toggle,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.translate_rounded, size: 16, color: foreground),
              SizedBox(width: 6.w),
              Obx(
                () => Text(
                  service.isArabic ? 'English' : 'العربية',
                  style: TextStyle(
                    color: foreground,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
