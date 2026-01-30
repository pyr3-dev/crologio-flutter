import 'package:crologio/presentation/coach/students/coach_students_controller.dart';
import 'package:get/get.dart';

class CoachStudentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoachStudentsController>(() => CoachStudentsController());
  }
}
