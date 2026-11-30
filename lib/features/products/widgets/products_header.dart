import 'package:elkood_store/common_imports.dart';

import '../../../core/services/auth_service.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../home/home_controller.dart';

/// Greeting row at the top of the products tab.
class ProductsHeader extends StatelessWidget {
  const ProductsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final auth = Get.find<AuthService>();
    final cart = Get.find<CartController>();

    return Row(
      children: [
        Obx(() {
          final user = auth.user.value;
          return Container(
            width: 46.w,
            height: 46.w,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              gradient: AppColors.brandGradient,
              shape: BoxShape.circle,
            ),
            child: CustomText(
              text: user?.initials ?? '',
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          );
        }),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => CustomText(
                  text: l10n.hello(
                    (auth.user.value?.name.firstname.isNotEmpty ?? false)
                        ? auth.user.value!.name.firstname.capitalizeFirst!
                        : auth.user.value?.username ?? '',
                  ),
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                  maxLines: 1,
                ),
              ),
              CustomText(
                text: l10n.discover,
                fontSize: 24.sp,
                fontWeight: FontWeight.w800,
              ),
            ],
          ),
        ),
        Obx(
          () => _RoundIconButton(
            icon: Icons.shopping_bag_outlined,
            badge: cart.itemsCount,
            onTap: () => Get.find<HomeController>().changeTab(1),
          ),
        ),
      ],
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    required this.onTap,
    this.badge = 0,
  });

  final IconData icon;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: badge > 0,
      backgroundColor: AppColors.accent,
      offset: const Offset(-2, 2),
      label: Text('$badge'),
      child: Material(
        color: AppColors.surface,
        shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(11.w),
            child: Icon(icon, size: 22, color: AppColors.textPrimary),
          ),
        ),
      ),
    );
  }
}
