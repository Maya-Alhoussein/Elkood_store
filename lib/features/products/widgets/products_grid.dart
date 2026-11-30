import 'package:elkood_store/common_imports.dart';

import '../controllers/products_controller.dart';
import 'product_card.dart';

class ProductsGrid extends GetView<ProductsController> {
  const ProductsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final products = controller.filteredProducts;

      if (products.isEmpty) {
        return SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off_rounded,
                size: 64.w,
                color: AppColors.textSecondary,
              ),
              SizedBox(height: 12.h),
              CustomText(
                text: context.l10n.noSearchResults,
                color: AppColors.textSecondary,
              ),
            ],
          ).animate().fadeIn(),
        );
      }

      return SliverPadding(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
        sliver: SliverGrid.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14.h,
            crossAxisSpacing: 14.w,
            childAspectRatio: 0.58,
          ),
          itemBuilder: (_, index) =>
              ProductCard(product: products[index])
                  .animate(key: ValueKey(products[index].id))
                  .fadeIn(duration: 350.ms, delay: (40 * (index % 8)).ms)
                  .slideY(begin: 0.15, curve: Curves.easeOut),
        ),
      );
    });
  }
}
