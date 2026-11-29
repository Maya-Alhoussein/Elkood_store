import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/formatters.dart';
import '../../../data/models/cart/saved_cart/saved_cart.dart';
import '../../../shared/widgets/product_image.dart';

class SavedCartCard extends StatelessWidget {
  const SavedCartCard({super.key, required this.cart, required this.onTap});

  final SavedCart cart;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Get.locale?.languageCode ?? 'en';
    final badgeColor = cart.fromServer ? AppColors.accent : AppColors.success;

    return DecoratedBox(
      decoration: AppColors.card(),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomText(
                      text: l10n.cartNumber(cart.id),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: CustomText(
                        text: cart.fromServer
                            ? l10n.fromServer
                            : l10n.savedOnDevice,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: badgeColor,
                      ),
                    ),
                    const Spacer(),
                    CustomText(
                      text: Formatters.price(cart.total),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.accent,
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text:
                      '${Formatters.date(cart.date, locale)} · ${l10n.itemsCount(cart.itemsCount)}',
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                ),
                SizedBox(height: 12.h),
                SizedBox(
                  height: 48.w,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: cart.items.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (_, i) => Container(
                      width: 48.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.border),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: ProductImage(
                        url: cart.items[i].product.image,
                        padding: 4,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
