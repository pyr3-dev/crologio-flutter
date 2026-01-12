import 'package:auth_module/auth_module_export.dart';

class DashboardViewModel extends GetxController {
  final Rxn<LoginResponse> user = Rxn<LoginResponse>();

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  void loadUser() {
    user.value = getStorageService.getUserData();
  }

  void logout() async {
    await authRepository.logout();
  }
}
