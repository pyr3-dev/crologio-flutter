import 'package:crologio/export.dart';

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

  /// Check session and navigate based on user role
  Future<void> _checkSessionStatus() async {
    _log.info('Checking for session cookie...');

    try {
      // Check if connect.sid cookie exists
      final hasSessionCookie = await dioClient.getCookie('connect.sid');
      _log.info('Has connect.sid cookie: $hasSessionCookie');

      if (hasSessionCookie != null && hasSessionCookie.value.isNotEmpty) {
        // Get user data to determine role
        final userData = getStorageService.getUserData();
        if (userData != null) {
          _navigateBasedOnRole(userData);
        } else {
          // No user data, go to sign in
          Get.offAllNamed(AppRoutes.signIn);
        }
      } else {
        Get.offAllNamed(AppRoutes.signIn);
      }
    } catch (e) {
      _log.warning('Error checking session cookie: $e');
      Get.offAllNamed(AppRoutes.signIn);
    }
  }

  /// Navigate to appropriate dashboard based on user role
  void _navigateBasedOnRole(LoginResponse user) {
    final role = UserRole.fromString(user.role);
    _log.info('User role: ${user.role}, navigating to ${role.name} dashboard');

    switch (role) {
      case UserRole.coach:
        Get.offAllNamed(AppRoutes.coachDashboard);
      case UserRole.student:
        Get.offAllNamed(AppRoutes.studentDashboard);
    }
  }
}
