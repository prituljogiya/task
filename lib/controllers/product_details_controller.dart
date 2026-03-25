import 'package:get/get.dart';

import '../core/app_constants.dart';
import '../core/app_notifier.dart';
import '../models/product_details_model.dart';
import '../repositories/product_repository.dart';

class ProductDetailsController extends GetxController {
  ProductDetailsController({
    required ProductRepository productRepository,
  }) : _productRepository = productRepository;

  final ProductRepository _productRepository;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<ProductDetailsModel> product = Rxn<ProductDetailsModel>();
  int? _currentProductId;

  @override
  void onInit() {
    super.onInit();
    final dynamic idArg = Get.parameters['id'] ?? Get.arguments;
    final int? id = int.tryParse('$idArg');
    if (id == null) {
      errorMessage.value = AppStrings.invalidProductId;
      AppNotifier.showError(errorMessage.value);
      return;
    }
    _currentProductId = id;
    fetchProductDetails(id);
  }

  void retryFetch() {
    final id = _currentProductId;
    if (id != null) {
      fetchProductDetails(id);
    }
  }

  Future<void> fetchProductDetails(int id) async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';

    final responseModel = await _productRepository.getProductDetails(id);
    if ((responseModel.message ?? '').isNotEmpty) {
      errorMessage.value = responseModel.message!;
      AppNotifier.showError(responseModel.message!);
      isLoading.value = false;
      return;
    }

    product.value = responseModel;
    isLoading.value = false;
  }
}
