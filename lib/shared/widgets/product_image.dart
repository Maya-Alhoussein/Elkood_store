import 'package:cached_network_image/cached_network_image.dart';
import 'package:elkood_store/common_imports.dart';
import 'package:shimmer/shimmer.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.url, this.padding = 12});

  final String url;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(padding),
      child: CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.contain,
        fadeInDuration: const Duration(milliseconds: 300),
        placeholder: (_, _) => Shimmer.fromColors(
          baseColor: AppColors.surfaceMuted,
          highlightColor: Colors.white,
          child: Container(color: AppColors.surfaceMuted),
        ),
        errorWidget: (_, _, _) => const Icon(
          Icons.image_not_supported_outlined,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
