import 'package:get/get.dart';

import '../core/app_notifier.dart';
import '../core/app_routes.dart';
import '../models/product.dart';
import '../repositories/product_repository.dart';
import '../services/session_service.dart';

class HomeController extends GetxController {
  HomeController({
    required ProductRepository productRepository,
    required SessionService sessionService,
  })  : _productRepository = productRepository,
        _sessionService = sessionService;

  final ProductRepository _productRepository;
  final SessionService _sessionService;

  final RxList<Products> products = <Products>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isFetchingMore = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool hasMore = true.obs;

  static const int _limit = 10;
  static const String _paramSkip = 'skip';
  static const String _paramLimit = 'limit';
  int _skip = 0;
  int _total = 0;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> logout() async {
    await _sessionService.clearSession();
    Get.offAllNamed(AppRoutes.login);
  }

  Future<void> fetchProducts() async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = '';
    _skip = 0;
    _total = 0;
    hasMore.value = true;

    final responseModel = await _productRepository.fetchProducts(_buildQueryParams(0));
    if ((responseModel.message ?? '').isNotEmpty) {
      errorMessage.value = responseModel.message!;
      AppNotifier.showError(responseModel.message!);
      isLoading.value = false;
      return;
    }

    final fetched = responseModel.products ?? <Products>[];
    _total = responseModel.total ?? 0;
    _skip = fetched.length;
    hasMore.value = _skip < _total;
    products.assignAll(fetched);
    isLoading.value = false;
  }

  Future<void> fetchMoreProducts() async {
    if (!hasMore.value || isFetchingMore.value || isLoading.value) return;

    isFetchingMore.value = true;
    errorMessage.value = '';

    final responseModel = await _productRepository.fetchProducts(
      _buildQueryParams(_skip),
    );
    if ((responseModel.message ?? '').isNotEmpty) {
      errorMessage.value = responseModel.message!;
      AppNotifier.showError(responseModel.message!);
      isFetchingMore.value = false;
      return;
    }

    final fetched = responseModel.products ?? <Products>[];
    _total = responseModel.total ?? _total;
    _skip += fetched.length;
    hasMore.value = _skip < _total;

    final existingIds = products.map((p) => p.id).toSet();
    products.addAll(fetched.where((p) => !existingIds.contains(p.id)));
    isFetchingMore.value = false;
  }

  Map<String, dynamic> _buildQueryParams(int skip) {
    return <String, dynamic>{
      _paramSkip: skip,
      _paramLimit: _limit,
    };
  }
}
