import 'package:elkood_store/common_imports.dart';

import '../cart/controllers/cart_controller.dart';
import '../cart/views/cart_screen.dart';
import '../products/views/products_screen.dart';
import '../profile/views/profile_screen.dart';
import 'home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  static const _tabs = [ProductsScreen(), CartScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cart = Get.find<CartController>();

    return Obx(
      () => Scaffold(
        body: IndexedStack(index: controller.currentTab.value, children: _tabs),
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            border: const Border(top: BorderSide(color: AppColors.border)),
            boxShadow: AppColors.barShadow,
          ),
          child: NavigationBar(
            selectedIndex: controller.currentTab.value,
            onDestinationSelected: controller.changeTab,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.storefront_outlined),
                selectedIcon: const Icon(Icons.storefront_rounded),
                label: l10n.products,
              ),
              NavigationDestination(
                icon: _CartIcon(count: cart.itemsCount, selected: false),
                selectedIcon: _CartIcon(count: cart.itemsCount, selected: true),
                label: l10n.cart,
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline_rounded),
                selectedIcon: const Icon(Icons.person_rounded),
                label: l10n.profile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartIcon extends StatelessWidget {
  const _CartIcon({required this.count, required this.selected});

  final int count;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: count > 0,
      backgroundColor: AppColors.accent,
      label: Text('$count')
          .animate(key: ValueKey(count))
          .scale(duration: 300.ms, curve: Curves.elasticOut),
      child: Icon(
        selected ? Icons.shopping_bag_rounded : Icons.shopping_bag_outlined,
      ),
    );
  }
}
