import 'package:crologio/export.dart';

class StudentDashboardController extends GetxController {
  final Rxn<LoginResponse> user = Rxn<LoginResponse>();

  @override
  void onInit() {
    super.onInit();
    loadUser();
    socketService.connect();
  }

  void loadUser() {
    user.value = getStorageService.getUserData();
  }

  void logout() async {
    await authApiClient.logout();
  }
}
