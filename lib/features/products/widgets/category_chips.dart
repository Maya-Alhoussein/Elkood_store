import 'package:elkood_store/common_imports.dart';

import '../controllers/products_controller.dart';

class CategoryChips extends GetView<ProductsController> {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      child: Obx(() {
        final categories = ['', ...controller.categories];
        final selected = controller.selectedCategory.value;

        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          itemCount: categories.length,
          separatorBuilder: (_, _) => SizedBox(width: 8.w),
          itemBuilder: (_, index) {
            final category = categories[index];
            final isSelected = category == selected;
            return ChoiceChip(
              label: Text(
                category.isEmpty
                    ? context.l10n.allCategories
                    : category.capitalizeFirst!,
              ),
              selected: isSelected,
              showCheckmark: false,
              selectedColor: AppColors.primary,
              backgroundColor: AppColors.surfaceMuted,
              side: BorderSide.none,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.textSecondary,
                fontWeight: FontWeight.w600,
                fontSize: 13.sp,
              ),
              onSelected: (_) => controller.selectCategory(category),
            );
          },
        );
      }),
    );
  }
}
