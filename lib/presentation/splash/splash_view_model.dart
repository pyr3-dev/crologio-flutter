import '../../../../export.dart';

class SplashController extends GetxController {
  final _log = Logger('SplashController');

  @override
  void onInit() {
    super.onInit();

    /// If the platform is web, directly check login status without splash
    if (kIsWeb) {
      _checkLoginStatus();
    } else {
      _navigateToNextScreen();
    }
  }

  /// **Handles navigation after the splash delay for mobile platforms**
  void _navigateToNextScreen() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Simulate some loading time fonr the splash screen
      _log.info('Navigating to next screen after splash delay...');
      Future.delayed(const Duration(seconds: 3), () {
        _checkLoginStatus();
      });
    });
  }
//
  /// Checks the login status of the user and navigates to the
  /// appropriate screen based on that status. If the user is logged
  /// in, navigates to the home screen. If the user is not logged in,
  /// navigates to the login screen.
  Future<void> _checkLoginStatus() async {
    _log.info('Checking login status...');
    final isLoggedIn = await getStorageService.getToken() != null;
    _log.info('Is authenticated: $isLoggedIn');
    if (isLoggedIn) {
      Get.offAllNamed(AppRoutes.coachDashboard);
    } else {
      Get.offAllNamed(AppRoutes.signIn);
    }
  }
}
