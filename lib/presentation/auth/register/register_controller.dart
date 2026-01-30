import 'package:crologio/export.dart';

class RegisterController extends GetxController {
  final _log = Logger('RegisterController');

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final selectedUserType = Rxn<String>();
  final currentStep = 1.obs;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final repeatEmailController = TextEditingController();
  final passwordController = TextEditingController();
  final repeatPasswordController = TextEditingController();

  final associationNameController = TextEditingController();
  final associationDescriptionController = TextEditingController();

  final isPasswordHidden = true.obs;
  final isRepeatPasswordHidden = true.obs;

  final userTypeFormKey = GlobalKey<FormState>();
  final detailsFormKey = GlobalKey<FormState>();
  final formValidations = FormValidations();

  void selectUserType(String userType) {
    selectedUserType.value = userType;
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRepeatPasswordVisibility() {
    isRepeatPasswordHidden.value = !isRepeatPasswordHidden.value;
  }

  void proceedToDetails() {
    if (selectedUserType.value != null) {
      currentStep.value = 2;
    }
  }

  void backToUserType() {
    currentStep.value = 1;
    clearDetailsForm();
  }

  void clearDetailsForm() {
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    repeatEmailController.clear();
    passwordController.clear();
    repeatPasswordController.clear();
    associationNameController.clear();
    associationDescriptionController.clear();
  }

  Future<void> register() async {
    if (!detailsFormKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      Map<String, dynamic> registrationData = {
        'userType': selectedUserType.value,
        'email': emailController.text.trim(),
        'repeatEmail': repeatEmailController.text.trim(),
        'password': passwordController.text,
        'repeatPassword': repeatPasswordController.text,
      };

      if (selectedUserType.value == 'coach' ||
          selectedUserType.value == 'student') {
        registrationData['firstName'] = firstNameController.text.trim();
        registrationData['lastName'] = lastNameController.text.trim();
      } else if (selectedUserType.value == 'association') {
        registrationData['associationName'] = associationNameController.text
            .trim();
        registrationData['associationDescription'] =
            associationDescriptionController.text.trim();
      }

      final response = await authApiClient.register(registrationData);

      _log.info('RegisterController: Registration successful');
      _log.info(response.email);
      _log.info(response.role);

      ShowCustomToast().showSuccessToast(
        description:
            "Registration successful Please check your email for verification.",
      );
      Get.offAllNamed(AppRoutes.signIn);
    } on ApiException catch (e) {
      _log.warning('RegisterController: Registration failed: $e');
      errorMessage.value = e.toString();
      ShowCustomToast().showErrorToast(description: e.toString());
    } catch (e) {
      _log.severe('RegisterController: Unexpected error: $e');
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
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    repeatEmailController.dispose();
    passwordController.dispose();
    repeatPasswordController.dispose();
    associationNameController.dispose();
    associationDescriptionController.dispose();
    super.onClose();
  }
}
