import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/search_field.dart';
import '../controllers/products_controller.dart';
import '../widgets/category_chips.dart';
import '../widgets/products_grid.dart';
import '../widgets/products_shimmer.dart';

class ProductsScreen extends GetView<ProductsController> {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SafeArea(
      child: Obx(() {
        switch (controller.status.value) {
          case LoadStatus.loading:
            return const ProductsShimmer();
          case LoadStatus.error:
            return ErrorView(
              message: controller.error.value?.localizedMessage(l10n) ??
                  l10n.errorUnknown,
              onRetry: controller.fetchProducts,
            );
          case LoadStatus.success:
            return RefreshIndicator(
              onRefresh: controller.fetchProducts,
              child: CustomScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: l10n.discover,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w800,
                          ),
                          CustomText(
                            text: l10n.discoverSubtitle,
                            fontSize: 14.sp,
                            color: AppColors.textSecondary,
                          ),
                          SizedBox(height: 16.h),
                          SearchField(
                            hintText: l10n.searchHint,
                            onChanged: controller.search,
                          ),
                          SizedBox(height: 12.h),
                        ],
                      ).animate().fadeIn(duration: 300.ms),
                    ),
                  ),
                  const SliverToBoxAdapter(child: CategoryChips()),
                  const ProductsGrid(),
                ],
              ),
            );
        }
      }),
    );
  }
}
