import '../../../auth_module_export.dart';


class SignInBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SignInViewModel>(SignInViewModel());
  }
}
