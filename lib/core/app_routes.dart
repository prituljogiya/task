import 'package:get/get.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/profile_screen.dart';
import '../screens/product/home_screen.dart';
import '../screens/product/product_details_screen.dart';
import '../controllers/auth_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/product_details_controller.dart';
import '../core/network/api_client.dart';
import '../repositories/auth_repository.dart';
import '../repositories/product_repository.dart';
import '../services/session_service.dart';
import 'app_constants.dart';

abstract final class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';
  static const String productDetails = '/product-details';
  static const String profile = '/profile';
}

final List<GetPage<dynamic>> appPages = [
  GetPage(
    name: AppRoutes.login,
    page: () => const LoginScreen(),
    binding: BindingsBuilder(() {
      Get.lazyPut<ApiClient>(ApiClient.new, fenix: true);
      Get.lazyPut<AuthRepository>(
        () => AuthRepositoryImpl(Get.find()),
        fenix: true,
      );
      Get.lazyPut<SessionService>(
        () => SessionService(Get.find()),
        fenix: true,
      );
      Get.lazyPut<AuthController>(
        () => AuthController(
          authRepository: Get.find(),
          sessionService: Get.find(),
        ),
      );
    }),
  ),
  GetPage(
    name: AppRoutes.home,
    page: () => const HomeScreen(),
    binding: BindingsBuilder(() {
      Get.lazyPut<ApiClient>(ApiClient.new, fenix: true);
      Get.lazyPut<ProductRepository>(
        () => ProductRepositoryImpl(Get.find()),
        fenix: true,
      );
      Get.lazyPut<SessionService>(
        () => SessionService(Get.find()),
        fenix: true,
      );
      Get.lazyPut<HomeController>(
        () => HomeController(
          productRepository: Get.find(),
          sessionService: Get.find(),
        ),
      );
    }),
    transition: Transition.fadeIn,
    transitionDuration: AppDuration.normal,
  ),
  GetPage(
    name: '${AppRoutes.productDetails}/:id',
    page: () => const ProductDetailsScreen(),
    binding: BindingsBuilder(() {
      Get.lazyPut<ApiClient>(ApiClient.new, fenix: true);
      Get.lazyPut<ProductRepository>(
        () => ProductRepositoryImpl(Get.find()),
        fenix: true,
      );
      Get.lazyPut<ProductDetailsController>(
        () => ProductDetailsController(
          productRepository: Get.find(),
        ),
      );
    }),
    transition: Transition.cupertino,
    transitionDuration: AppDuration.normal,
  ),
  GetPage(
    name: AppRoutes.profile,
    page: () => const ProfileScreen(),
    binding: BindingsBuilder(() {
      Get.lazyPut<ApiClient>(ApiClient.new, fenix: true);
      Get.lazyPut<AuthRepository>(
        () => AuthRepositoryImpl(Get.find()),
        fenix: true,
      );
      Get.lazyPut<SessionService>(
        () => SessionService(Get.find()),
        fenix: true,
      );
      Get.lazyPut<ProfileController>(
        () => ProfileController(
          authRepository: Get.find(),
          sessionService: Get.find(),
        ),
      );
    }),
    transition: Transition.cupertino,
    transitionDuration: AppDuration.normal,
  ),
];
