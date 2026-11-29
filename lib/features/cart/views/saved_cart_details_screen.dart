import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/formatters.dart';
import '../../../data/models/cart/saved_cart/saved_cart.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../controllers/saved_carts_controller.dart';
import '../widgets/cart_item_tile.dart';

class SavedCartDetailsScreen extends GetView<SavedCartsController> {
  const SavedCartDetailsScreen({super.key});

  Future<void> _delete(SavedCart cart) async {
    final l10n = appL10n;
    final confirmed = await showConfirmDialog(
      title: l10n.deleteCart,
      message: l10n.cartNumber(cart.id),
      confirmLabel: l10n.deleteCart,
    );
    if (!confirmed) return;
    await controller.deleteCart(cart);
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Get.arguments as SavedCart;
    final l10n = context.l10n;
    final locale = Get.locale?.languageCode ?? 'en';

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cartNumber(cart.id)),
        actions: [
          if (!cart.fromServer)
            IconButton(
              tooltip: l10n.deleteCart,
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () => _delete(cart),
            ),
        ],
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: cart.items.length + 1,
        separatorBuilder: (_, _) => SizedBox(height: 12.h),
        itemBuilder: (_, index) {
          if (index == 0) {
            return CustomText(
              text:
                  '${Formatters.date(cart.date, locale)} · ${l10n.itemsCount(cart.itemsCount)}',
              fontSize: 13.sp,
              color: AppColors.textSecondary,
            );
          }
          return CartItemTile(item: cart.items[index - 1])
              .animate()
              .fadeIn(delay: (50 * index).ms)
              .slideX(begin: 0.1);
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 12.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  CustomText(text: l10n.total, color: AppColors.textSecondary),
                  const Spacer(),
                  CustomText(
                    text: Formatters.price(cart.total),
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent,
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              FilledButton.icon(
                onPressed: cart.items.isEmpty
                    ? null
                    : () => controller.addToCurrentCart(cart),
                icon: const Icon(Icons.add_shopping_cart_rounded),
                label: Text(l10n.loadIntoCart),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
