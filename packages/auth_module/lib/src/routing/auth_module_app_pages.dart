import '../../auth_module_export.dart';

class AppPagesAuthModule {
  static final authModulePages = [
    GetPage(
      name: AppRoutesAuthModule.signIn,
      transition: Transition.noTransition,
      page: () => const SignInScreen(),
      binding: SignInBinding(), // Binding for LoginViewModel
    ),

    GetPage(
      name: AppRoutesAuthModule.dashboard,
      transition: Transition.noTransition,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(), // Binding for DashboardViewModel
    ),
  ];
}
