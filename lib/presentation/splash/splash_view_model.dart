import '../../../../export.dart';

class SplashController extends GetxController {
  final _log = Logger('SplashController');

  @override
  void onInit() {
    super.onInit();

    /// If the platform is web, directly check login status without splash
    if (kIsWeb) {
      _checkSessionStatus();
    } else {
      _navigateToNextScreen();
    }
  }

  void _navigateToNextScreen() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _log.info('Navigating to next screen after splash delay...');
      Future.delayed(const Duration(seconds: 3), () {
        _checkSessionStatus();
      });
    });
  }

  /// Simple check for connect.sid cookie only
  Future<void> _checkSessionStatus() async {
    _log.info('Checking for session cookie...');

    try {
      // Check if connect.sid cookie exists
      final hasSessionCookie = await dioClient.getCookie('connect.sid');
      _log.info('Has connect.sid cookie: $hasSessionCookie');

      if (hasSessionCookie != null && hasSessionCookie.value.isNotEmpty) {
        Get.offAllNamed(AppRoutes.coachDashboard);
      } else {
        Get.offAllNamed(AppRoutes.signIn);
      }
    } catch (e) {
      _log.warning('Error checking session cookie: $e');
      Get.offAllNamed(AppRoutes.signIn);
    }
  }
}
