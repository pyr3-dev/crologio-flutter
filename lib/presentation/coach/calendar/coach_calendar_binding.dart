import 'package:crologio/export.dart';

class CoachCalendarBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CoachCalendarController>(CoachCalendarController());
  }
}
