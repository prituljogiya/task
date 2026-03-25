import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/product_details_controller.dart';
import '../../core/app_constants.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/app_text.dart';
import '../../widgets/common/app_full_screen_error.dart';
import '../../widgets/common/app_screen_loader.dart';
import '../../widgets/common/details_row.dart';
import '../../widgets/common/section_card.dart';
import '../../widgets/product_details/product_gallery.dart';
import '../../widgets/product_details/product_highlights.dart';
import '../../widgets/product_details/product_title_and_category.dart';


class ProductDetailsScreen extends GetView<ProductDetailsController> {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: AppText(
          AppStrings.productsDetails,
          style: AppTextStyles.appTextTitle
              .copyWith(color: AppColors.onPrimary, fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const AppScreenLoader();
          }

          if (controller.errorMessage.value.isNotEmpty ||
              controller.product.value == null) {
            final message = controller.errorMessage.value.isNotEmpty
                ? controller.errorMessage.value
                : AppStrings.genericError;
            return AppFullScreenError(
              message: message,
              onRetry: controller.retryFetch,
            );
          }

          final product = controller.product.value!;

          final infoRows = <MapEntry<String, String>>[
            MapEntry(AppStrings.category, product.category ?? AppStrings.dash),
            MapEntry(AppStrings.brand, product.brand ?? AppStrings.dash),
            MapEntry(AppStrings.sku, product.sku ?? AppStrings.dash),
            MapEntry(AppStrings.stock, '${product.stock ?? 0}'),
            MapEntry(
              AppStrings.availability,
              product.availabilityStatus ?? AppStrings.dash,
            ),
            MapEntry(
              AppStrings.shipping,
              product.shippingInformation ?? AppStrings.dash,
            ),
            MapEntry(
              AppStrings.warranty,
              product.warrantyInformation ?? AppStrings.dash,
            ),
            MapEntry(
              AppStrings.returnPolicy,
              product.returnPolicy ?? AppStrings.dash,
            ),
          ];

          const tabBar = TabBar(
            labelColor: AppColors.textPrimary,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: AppStrings.description),
              Tab(text: AppStrings.productInformation),
            ],
          );

          return DefaultTabController(
            length: 2,
            child: Column(
              children: [
                // Fixed header: gallery + title + highlights.
                // Only the tab content below scrolls.
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.md,
                    AppSpacing.md,
                    AppSpacing.sm,
                  ),
                  child: ProductGallery(images: product.images ?? const []),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: AppSpacing.lg),
                      ProductTitleAndCategory(
                        title: product.title ?? '',
                        category: product.category ?? '',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ProductHighlights(
                        price: product.price ?? 0,
                        discount: product.discountPercentage ?? 0,
                        rating: product.rating ?? 0,
                        stock: product.stock ?? 0,
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                  ),
                ),
                // Pinned tab bar (not part of any scroll view).
                tabBar,
                // Only this area scrolls.
                Expanded(
                  child: TabBarView(
                    children: [
                      ListView(
                        key: const PageStorageKey('product-desc'),
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.xl,
                        ),
                        children: [
                          SectionCard(
                            title: AppStrings.description,
                            child: AppText(
                              product.description ?? AppStrings.dash,
                              style: AppTextStyles.productDescription,
                            ),
                          ),
                        ],
                      ),
                      ListView(
                        key: const PageStorageKey('product-info'),
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.xl,
                        ),
                        children: [
                          SectionCard(
                            title: AppStrings.productInformation,
                            child: Column(
                              children: infoRows
                                  .map(
                                    (row) => DetailsRow(
                                      label: row.key,
                                      value: row.value,
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

