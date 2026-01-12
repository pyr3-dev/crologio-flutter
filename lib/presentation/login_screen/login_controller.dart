import '../../export.dart';

class LoginController extends GetxController {
  final _log = Logger('LoginController');

  // Observable states
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  // Text controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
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

      // Show success and navigate
      ShowCustomToast().showSuccessToast(description: "Login successful");
      Get.toNamed(AppRoutes.dashboard);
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

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
