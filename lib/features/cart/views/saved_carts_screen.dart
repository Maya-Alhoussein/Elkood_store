import 'package:elkood_store/common_imports.dart';

import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../controllers/saved_carts_controller.dart';
import '../widgets/saved_cart_card.dart';

class SavedCartsScreen extends GetView<SavedCartsController> {
  const SavedCartsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.savedCarts)),
      body: Obx(() {
        final carts = controller.allCarts;
        final loadingServer =
            controller.serverStatus.value == LoadStatus.loading;

        if (carts.isEmpty && loadingServer) {
          return const Center(child: CircularProgressIndicator());
        }
        if (carts.isEmpty) {
          return EmptyStateWidget(title: l10n.noSavedCarts);
        }

        return RefreshIndicator(
          onRefresh: controller.fetchServerCarts,
          child: ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: carts.length + (loadingServer ? 1 : 0),
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (_, index) {
              if (index == carts.length) {
                return const Center(child: CircularProgressIndicator());
              }
              final cart = carts[index];
              return SavedCartCard(
                cart: cart,
                onTap: () =>
                    Get.toNamed(AppRoutes.savedCartDetails, arguments: cart),
              )
                  .animate()
                  .fadeIn(duration: 300.ms, delay: (60 * index).ms)
                  .slideY(begin: 0.15);
            },
          ),
        );
      }),
    );
  }
}
