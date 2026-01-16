import 'package:get/get.dart';
import 'court_book_controller.dart';

class CourtBookBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CourtBookController>(() => CourtBookController());
  }
}
