import 'package:crologio/export.dart';

class CoachDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CoachDashboardController>(CoachDashboardController());
  }
}
