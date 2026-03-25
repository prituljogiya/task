import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../controllers/product_details_controller.dart';
import '../core/app_constants.dart';
import '../core/app_notifier.dart';
import '../core/app_routes.dart';

class ConnectivityService extends GetxService {
  final RxBool isOffline = false.obs;
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  @override
  void onInit() {
    super.onInit();
    _observeConnectivity();
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }

  Future<void> retry() async {
    final results = await Connectivity().checkConnectivity();
    final offlineNow = results.every((r) => r == ConnectivityResult.none);
    isOffline.value = offlineNow;

    if (!offlineNow) {
      _refreshCurrentScreenData();
      AppNotifier.showInfo(
        AppStrings.connected,
        AppStrings.internetRestored,
      );
    }
  }

  void _observeConnectivity() {
    _subscription = Connectivity().onConnectivityChanged.listen((results) {
      final offlineNow = results.every((r) => r == ConnectivityResult.none);
      final wasOffline = isOffline.value;
      isOffline.value = offlineNow;

      if (wasOffline && !offlineNow) {
        _refreshCurrentScreenData();
      }
    });
  }

  void _refreshCurrentScreenData() {
    if (Get.currentRoute == AppRoutes.home && Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().fetchProducts();
      return;
    }

    if (Get.currentRoute.startsWith(AppRoutes.productDetails) &&
        Get.isRegistered<ProductDetailsController>()) {
      Get.find<ProductDetailsController>().retryFetch();
    }
  }
}
