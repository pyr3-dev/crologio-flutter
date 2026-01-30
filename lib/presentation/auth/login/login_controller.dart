import 'package:crologio/export.dart';

class LoginController extends GetxController {
  final _log = Logger('LoginController');

  // Observable states
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  // Text controllers
  final TextEditingController emailController = TextEditingController(
    // text: "jjustoe04@gmail.com",
  );
  final TextEditingController passwordController = TextEditingController(
    // text: "123",
  );
  final isPasswordHidden = true.obs;

  // Form key
  final loginFormKey = GlobalKey<FormState>();

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> login() async {
    // Validate form
    if (!loginFormKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await authApiClient.login(
        emailController.text.trim(),
        passwordController.text,
      );

      _log.info('SignInViewModel: Login successful');

      // Store user data and token
      getStorageService.setUserData(response);
      getStorageService.setToken(response.email);

      // Show success and navigate based on role
      ShowCustomToast().showSuccessToast(description: "Login successful");
      _navigateBasedOnRole(response);
    } on ApiException catch (e) {
      _log.warning('SignInViewModel: Login failed: $e');
      errorMessage.value = e.toString();
      ShowCustomToast().showErrorToast(description: e.toString());
    } catch (e) {
      _log.severe('SignInViewModel: Unexpected error: $e');
      errorMessage.value = 'An unexpected error occurred';
      ShowCustomToast().showErrorToast(
        description: 'An unexpected error occurred. Please try again.',
      );
    } finally {
      isLoading.value = false;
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
