import 'package:get/get.dart';
import 'club_membership_controller.dart';

class ClubMembershipBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ClubMembeShipController());
  }
}
