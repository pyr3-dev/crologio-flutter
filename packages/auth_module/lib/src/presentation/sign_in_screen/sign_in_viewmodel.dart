import '../../../auth_module_export.dart';

/// ViewModel for login screen using GetX for state management.
class SignInViewModel extends GetxController {
  final _log = Logger('SignInViewModel');

  /// Command object that handles login logic and exposes result to UI.
  late Command1 loginCommand;

  /// Controller for email input field.
  final TextEditingController emailController = TextEditingController(
    // text: "ramghumaliya10@gmail.com",
  );

  /// Controller for password input field.
  final TextEditingController passwordController = TextEditingController(
    // text: "Ram@1234",
  );

  // Observable to toggle password visibility
  var isPasswordHidden = true.obs;

  /// Toggles the visibility of the password field.
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  /// Global key to validate the form.
  final loginFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    // Bind command to the private login method
    loginCommand = Command1<LoginResponse, (String email, String password)>(
      _login,
    );
  }

  /// Private method to handle the login logic.
  ///
  /// Takes a tuple [credentials] with email and password,
  /// calls [authRepository.login], handles the UI response (toast, navigation),
  /// and logs the status.
  ///
  /// Returns [Result] with [LoginResponse] if successful or an error otherwise.
  Future<Result<LoginResponse>> _login((String, String) credentials) async {
    final (email, password) = credentials;

    _log.info('SignInViewModel: Attempting login for email: $email');

    final result = await authRepository.login(email: email, password: password);

    switch (result) {
      case Ok<LoginResponse>():
        _log.info('SignInViewModel: Login successful, storing token.');
        getStorageService.setUserData(result.value);
        getStorageService.setToken(result.value.email);
        Get.toNamed(AppRoutesAuthModule.dashboard);

        ShowCustomToast().showSuccessToast(description: "Login successful");
        break;

      case ResultError<LoginResponse>():
        _log.warning('SignInViewModel: Login failed: ${result.error}');
        ShowCustomToast().showErrorToast(description: result.error.toString());
        break;
    }

    // Reset the command's result after UI is notified, to allow re-execution
    loginCommand.clearResult();
    return result;
  }

  @override
  void onClose() {
    // emailController.dispose();
    // passwordController.dispose();
    super.onClose();
  }
}
