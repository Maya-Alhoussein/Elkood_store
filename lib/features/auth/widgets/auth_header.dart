import 'package:elkood_store/common_imports.dart';

import '../../../shared/widgets/language_button.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 36.h),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32.r)),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Align(
              alignment: AlignmentDirectional.centerEnd,
              child: LanguageButton(color: Colors.white),
            ),
            Icon(Icons.shopping_bag_rounded, color: Colors.white, size: 44.w)
                .animate()
                .scale(duration: 500.ms, curve: Curves.easeOutBack),
            SizedBox(height: 16.h),
            CustomText(
              text: title,
              fontSize: 28.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1),
            SizedBox(height: 6.h),
            CustomText(
              text: subtitle,
              fontSize: 15.sp,
              color: Colors.white.withValues(alpha: 0.85),
            ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
          ],
        ),
      ),
    );
  }
}
