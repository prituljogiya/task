import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/home_controller.dart';
import '../../core/app_constants.dart' show AppColors, AppStrings, AppSpacing;
import '../../core/app_routes.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/app_error_banner.dart';
import '../../widgets/app_pagination_loader.dart';
import '../../widgets/app_text.dart';
import '../../widgets/common/app_full_screen_error.dart';
import '../../widgets/common/app_screen_loader.dart';
import '../../widgets/product_card.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController _ctrl = Get.find<HomeController>();
  final ScrollController _scroll = ScrollController();

  static const double _triggerOffset = 200.0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scroll.position.pixels >=
        _scroll.position.maxScrollExtent - _triggerOffset) {
      _ctrl.fetchMoreProducts();
    }
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: AppText(
          AppStrings.products,
          style: AppTextStyles.appTextTitle
              .copyWith(color: AppColors.onPrimary, fontSize: 18),
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            padding: const EdgeInsets.all(16.0),
            icon: const Icon(Icons.person_outline_rounded),
            onPressed: () => Get.toNamed(AppRoutes.profile),
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          if (_ctrl.isLoading.value) return const AppScreenLoader();
          if (_ctrl.errorMessage.value.isNotEmpty && _ctrl.products.isEmpty) {
            return AppFullScreenError(
              message: _ctrl.errorMessage.value,
              icon: Icons.wifi_off_outlined,
              onRetry: _ctrl.fetchProducts,
            );
          }
          return _buildList();
        }),
      ),
    );
  }

  Widget _buildList() {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: _ctrl.fetchProducts,
      child: CustomScrollView(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (_ctrl.errorMessage.value.isNotEmpty)
            SliverToBoxAdapter(
              child: AppErrorBanner(
                message: _ctrl.errorMessage.value,
                onRetry: _ctrl.fetchMoreProducts,
              ),
            ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, i) => ProductCard(
                  product: _ctrl.products[i],
                  onTap: () {
                    final id = _ctrl.products[i].id;
                    if (id != null) {
                      Get.toNamed('${AppRoutes.productDetails}/$id');
                    }
                  },
                ),
                childCount: _ctrl.products.length,
              ),
            ),
          ),
          if (_ctrl.isFetchingMore.value)
            const SliverToBoxAdapter(child: AppPaginationLoader()),
          if (!_ctrl.hasMore.value && _ctrl.products.isNotEmpty)
            SliverToBoxAdapter(
              child: AppText(
                AppStrings.seenAllProducts(_ctrl.products.length),
              ),
            ),
        ],
      ),
    );
  }
}
