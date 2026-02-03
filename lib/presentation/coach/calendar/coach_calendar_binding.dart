import 'package:crologio/export.dart';

class CoachCalendarBinding extends Bindings {
  @override
  void dependencies() {
    // Dashboard controller should already exist, but ensure it's available
    if (!Get.isRegistered<CoachDashboardController>()) {
      Get.put<CoachDashboardController>(CoachDashboardController());
    }

    Get.put<CoachCalendarController>(CoachCalendarController());
  }
}
