import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../core/app_constants.dart';
import '../core/app_text_styles.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
  });
  final Products product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.xs + 2),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppRadius.card,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _ProductThumbnail(url: product.thumbnail ?? ""),
            Expanded(child: _ProductInfo(product: product)),
          ],
        ),
      ),
    );
  }
}

class _ProductThumbnail extends StatelessWidget {
  const _ProductThumbnail({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(

      borderRadius: const BorderRadius.horizontal(left: Radius.circular(AppRadius.md)),
      child: CachedNetworkImage(
        imageUrl: url,
        width: 110,
        height: 130,

        fit: BoxFit.cover,
        placeholder: (_, __) => Container(
          width: 110,
          height: 130,
          color: AppColors.background,
          child: const Center(
            child: CircularProgressIndicator(
                strokeWidth: 2, color: AppColors.primary),
          ),
        ),
        errorWidget: (_, __, ___) => Container(
          width: 110,
          height: 130,
          color: AppColors.background,
          child: const Icon(Icons.broken_image_outlined, color: AppColors.disabled),
        ),
      ),
    );
  }
}

class _ProductInfo extends StatelessWidget {
  const _ProductInfo({required this.product});
  final Products product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm + 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.title ?? "",
            style: AppTextStyles.appTextTitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            product.description ?? "",
            style: AppTextStyles.productDescription,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs + 2),
          Row(
            children: [
              Text(
                '\$${product.price ?? 0.0}',
                style: AppTextStyles.productPrice,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                AppStrings.percentOff(product.discountPercentage ?? 0.0),
                style: AppTextStyles.productDiscount,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          RatingBarIndicator(
            rating: product.rating ?? 0.0,
            itemBuilder: (_, __) =>
                const Icon(Icons.star_rounded, color: AppColors.warning),
            itemCount: 5,
            itemSize: 14,
            unratedColor: AppColors.border,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            product.category ?? "",
            style: AppTextStyles.productCategory,
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 28,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 4),
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(AppRadius.sm))),
                textStyle: AppTextStyles.productButton,
              ),
              child: const Text(AppStrings.addToCart),
            ),
          ),
        ],
      ),
    );
  }
}
