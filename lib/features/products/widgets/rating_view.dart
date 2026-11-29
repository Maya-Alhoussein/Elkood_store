import 'package:elkood_store/common_imports.dart';

import '../../../data/models/product/product.dart';

class RatingView extends StatelessWidget {
  const RatingView({super.key, required this.rating, this.compact = false});

  final Rating rating;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 14.0 : 18.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, color: AppColors.accent, size: size),
        const SizedBox(width: 2),
        CustomText(
          text: rating.rate.toStringAsFixed(1),
          fontSize: compact ? 12.sp : 14.sp,
          fontWeight: FontWeight.w700,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: CustomText(
            text: compact
                ? '(${rating.count})'
                : context.l10n.reviews(rating.count),
            fontSize: compact ? 12.sp : 14.sp,
            color: AppColors.textSecondary,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
