import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/formatters.dart';
import '../../../data/models/product/product.dart';
import '../../../shared/widgets/product_image.dart';
import '../../../shared/widgets/quantity_selector.dart';
import '../../cart/controllers/cart_controller.dart';
import '../widgets/rating_view.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = Get.arguments as Product;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 360.h,
            backgroundColor: AppColors.background,
            surfaceTintColor: Colors.transparent,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppColors.cardShadow,
                ),
                child: const BackButton(color: AppColors.textPrimary),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: SafeArea(
                child: Hero(
                  tag: 'product-${product.id}',
                  child: ProductImage(url: product.image, padding: 32),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
                boxShadow: AppColors.barShadow,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                    [
                          Center(
                            child: Container(
                              width: 40.w,
                              height: 4.h,
                              margin: EdgeInsets.only(bottom: 16.h),
                              decoration: BoxDecoration(
                                color: AppColors.border,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: CustomText(
                              text: product.category.capitalizeFirst!,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.accent,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          CustomText(
                            text: product.title,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w800,
                            height: 1.3,
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              RatingView(rating: product.rating),
                              const Spacer(),
                              CustomText(
                                text: Formatters.price(product.price),
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w800,
                                color: AppColors.accent,
                              ),
                            ],
                          ),
                          SizedBox(height: 18.h),
                          const Divider(),
                          SizedBox(height: 18.h),
                          CustomText(
                            text: l10n.description,
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w700,
                          ),
                          SizedBox(height: 8.h),
                          CustomText(
                            text: product.description,
                            fontSize: 14.sp,
                            color: AppColors.textSecondary,
                            height: 1.6,
                          ),
                          SizedBox(height: 120.h),
                        ]
                        .animate(interval: 60.ms)
                        .fadeIn(duration: 350.ms)
                        .slideY(begin: 0.2, curve: Curves.easeOut),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomBar(product: product),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    final l10n = context.l10n;

    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: const Border(top: BorderSide(color: AppColors.border)),
        boxShadow: AppColors.barShadow,
      ),
      child: SafeArea(
        top: false,
        child: Obx(() {
          final quantity = cart.quantityOf(product);
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SizeTransition(sizeFactor: animation, child: child),
            ),
            child: quantity == 0
                ? FilledButton.icon(
                    key: const ValueKey('add'),
                    onPressed: () => cart.addProduct(product),
                    icon: const Icon(Icons.add_shopping_cart_rounded),
                    label: Text(l10n.addToCart),
                  )
                : Row(
                    key: const ValueKey('inCart'),
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.success,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: CustomText(
                          text: l10n.inCart,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      QuantitySelector(
                        quantity: quantity,
                        onIncrement: () => cart.increment(product),
                        onDecrement: () => cart.decrement(product),
                      ),
                    ],
                  ),
          );
        }),
      ),
    );
  }
}
