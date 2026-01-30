import 'package:get/get.dart';
import 'club_detail_controller.dart';

class ClubDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ClubDetailController());
  }
}
