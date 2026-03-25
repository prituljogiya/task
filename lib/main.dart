import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'core/app_routes.dart';
import 'core/app_theme.dart';
import 'services/connectivity_service.dart';
import 'services/session_service.dart';
import 'widgets/global_connectivity_banner.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put<GetStorage>(GetStorage(), permanent: true);
  Get.put<ConnectivityService>(ConnectivityService(), permanent: true);

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = SessionService(Get.find()).isLoggedIn;
    return GetMaterialApp(
      title: 'Flutter task',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: isLoggedIn ? AppRoutes.home : AppRoutes.login,
      getPages: appPages,
      defaultTransition: Transition.cupertino,
      builder: (context, child) {
        return Stack(
          children: [
            if (child != null) child,
            const GlobalConnectivityBanner(),
          ],
        );
      },
    );
  }
}
