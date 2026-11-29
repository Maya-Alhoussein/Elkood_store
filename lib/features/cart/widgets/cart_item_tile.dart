import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/formatters.dart';
import '../../../data/models/cart/cart_item/cart_item.dart';
import '../../../shared/widgets/product_image.dart';
import '../../../shared/widgets/quantity_selector.dart';

/// A cart line. Pass the callbacks to make it editable; omit them for a
/// read-only line (saved carts).
class CartItemTile extends StatelessWidget {
  const CartItemTile({
    super.key,
    required this.item,
    this.onIncrement,
    this.onDecrement,
  });

  final CartItem item;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;

  bool get _editable => onIncrement != null && onDecrement != null;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: AppColors.card(),
      child: Row(
        children: [
          Container(
            width: 80.w,
            height: 80.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: ProductImage(url: item.product.image, padding: 8),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: item.product.title,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  maxLines: 2,
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomText(
                        text: Formatters.price(item.total),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.accent,
                      ),
                    ),
                    if (_editable)
                      QuantitySelector(
                        quantity: item.quantity,
                        onIncrement: onIncrement!,
                        onDecrement: onDecrement!,
                      )
                    else
                      CustomText(
                        text: '× ${item.quantity}',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
