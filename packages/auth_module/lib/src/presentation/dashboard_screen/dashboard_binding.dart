import '../../../../auth_module_export.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<DashboardViewModel>(DashboardViewModel());
  }
}
