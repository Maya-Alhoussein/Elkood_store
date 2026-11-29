import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../home/home_controller.dart';
import '../controllers/cart_controller.dart';
import '../widgets/cart_item_tile.dart';

class CartScreen extends GetView<CartController> {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cart),
        actions: [
          Obx(
            () => AnimatedOpacity(
              opacity: controller.items.isEmpty ? 0 : 1,
              duration: const Duration(milliseconds: 200),
              child: IconButton(
                tooltip: l10n.clearCart,
                icon: const Icon(Icons.delete_sweep_outlined),
                onPressed:
                    controller.items.isEmpty ? null : controller.clearCart,
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.savedCarts,
            icon: const Icon(Icons.history_rounded),
            onPressed: () => Get.toNamed(AppRoutes.savedCarts),
          ),
        ],
      ),
      body: Obx(() {
        final items = controller.items;
        if (items.isEmpty) {
          return EmptyStateWidget(
            title: l10n.cartEmpty,
            subtitle: l10n.cartEmptySubtitle,
            actionLabel: l10n.browseProducts,
            onAction: () => Get.find<HomeController>().changeTab(0),
          );
        }
        return ListView.separated(
          padding: EdgeInsets.all(16.w),
          itemCount: items.length,
          separatorBuilder: (_, _) => SizedBox(height: 12.h),
          itemBuilder: (_, index) {
            final item = items[index];
            return Dismissible(
              key: ValueKey(item.product.id),
              direction: DismissDirection.endToStart,
              onDismissed: (_) => controller.removeItem(item),
              background: Container(
                alignment: AlignmentDirectional.centerEnd,
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                decoration: BoxDecoration(
                  color: AppColors.error,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.delete_outline_rounded,
                    color: Colors.white),
              ),
              child: CartItemTile(
                item: item,
                onIncrement: () => controller.increment(item.product),
                onDecrement: () => controller.decrement(item.product),
              ),
            )
                .animate(key: ValueKey('anim-${item.product.id}'))
                .fadeIn(duration: 300.ms, delay: (50 * index).ms)
                .slideX(begin: 0.1);
          },
        );
      }),
      bottomNavigationBar: Obx(
        () => AnimatedSize(
          duration: const Duration(milliseconds: 300),
          child: controller.items.isEmpty
              ? const SizedBox(width: double.infinity)
              : const _CheckoutBar(),
        ),
      ),
    );
  }
}

class _CheckoutBar extends GetView<CartController> {
  const _CheckoutBar();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 16.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(
            () => Row(
              children: [
                CustomText(
                  text:
                      '${l10n.total} · ${l10n.itemsCount(controller.itemsCount)}',
                  fontSize: 14.sp,
                  color: AppColors.textSecondary,
                ),
                const Spacer(),
                TweenAnimationBuilder<double>(
                  tween: Tween(end: controller.total),
                  duration: const Duration(milliseconds: 400),
                  builder: (_, value, _) => CustomText(
                    text: Formatters.price(value),
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Obx(
            () => PrimaryButton(
              label: l10n.saveCart,
              icon: Icons.save_alt_rounded,
              isLoading: controller.isSaving.value,
              onPressed: controller.saveCart,
            ),
          ),
        ],
      ),
    );
  }
}
