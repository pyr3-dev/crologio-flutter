import '../../export.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    //Attach Auth Module Pages
    ...AppPagesAuthModule.authModulePages,
  ];
}
