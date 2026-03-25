import 'package:flutter/material.dart';

import '../../core/app_constants.dart';
import 'product_highlight_chip.dart';

class ProductHighlights extends StatelessWidget {
  const ProductHighlights({
    super.key,
    required this.price,
    required this.discount,
    required this.rating,
    required this.stock,
  });

  final double price;
  final double discount;
  final double rating;
  final int stock;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        ProductHighlightChip(
          icon: Icons.payments_outlined,
          label: AppStrings.price,
          value: '\$${price.toStringAsFixed(2)}',
        ),
        ProductHighlightChip(
          icon: Icons.local_offer_outlined,
          label: AppStrings.discount,
          value: '${discount.toStringAsFixed(2)}%',
          valueColor: AppColors.primary,
        ),
        ProductHighlightChip(
          icon: Icons.star_rounded,
          label: AppStrings.rating,
          value: rating.toStringAsFixed(2),
          valueColor: AppColors.warning,
        ),
        ProductHighlightChip(
          icon: Icons.inventory_2_outlined,
          label: AppStrings.stock,
          value: '$stock',
        ),
      ],
    );
  }
}

