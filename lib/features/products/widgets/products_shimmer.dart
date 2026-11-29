import 'package:elkood_store/common_imports.dart';
import 'package:shimmer/shimmer.dart';

/// Skeleton shown while the catalogue loads.
class ProductsShimmer extends StatelessWidget {
  const ProductsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    Widget box({double? height, double? width, double radius = 14}) =>
        Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(radius),
          ),
        );

    return Shimmer.fromColors(
      baseColor: AppColors.surfaceMuted,
      highlightColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            box(height: 30.h, width: 160.w),
            SizedBox(height: 8.h),
            box(height: 16.h, width: 220.w),
            SizedBox(height: 16.h),
            box(height: 54.h),
            SizedBox(height: 16.h),
            Row(
              children: List.generate(
                4,
                (_) => Padding(
                  padding: EdgeInsetsDirectional.only(end: 8.w),
                  child: box(height: 34.h, width: 72.w, radius: 20),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 14.h,
                crossAxisSpacing: 14.w,
                childAspectRatio: 0.58,
                children: List.generate(4, (_) => box(radius: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
