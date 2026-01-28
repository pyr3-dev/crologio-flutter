import 'package:crologio/export.dart';

class StudentDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<StudentDashboardController>(StudentDashboardController());
  }
}
