import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/formatters.dart';
import '../../../data/models/product/product.dart';
import '../../../shared/widgets/product_image.dart';
import '../../cart/controllers/cart_controller.dart';
import 'rating_view.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: AppColors.card(),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () =>
              Get.toNamed(AppRoutes.productDetails, arguments: product),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(8.w, 8.w, 8.w, 0),
                  child: Hero(
                    tag: 'product-${product.id}',
                    child: ProductImage(url: product.image),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(12.w, 8.h, 10.w, 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: product.category.toUpperCase(),
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.secondary,
                      maxLines: 1,
                    ),
                    SizedBox(height: 3.h),
                    CustomText(
                      text: product.title,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      maxLines: 2,
                      height: 1.3,
                    ),
                    SizedBox(height: 4.h),
                    RatingView(rating: product.rating, compact: true),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomText(
                            text: Formatters.price(product.price),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        _AddButton(product: product),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    return Obx(() {
      final inCart = cart.contains(product);
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: inCart ? AppColors.success : AppColors.accent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: (inCart ? AppColors.success : AppColors.accent).withValues(
                alpha: 0.35,
              ),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => cart.addProduct(product),
          child: Padding(
            padding: const EdgeInsets.all(7),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) => RotationTransition(
                turns: Tween(begin: 0.5, end: 1.0).animate(animation),
                child: ScaleTransition(scale: animation, child: child),
              ),
              child: Icon(
                inCart ? Icons.check_rounded : Icons.add_rounded,
                key: ValueKey(inCart),
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ),
      );
    });
  }
}
