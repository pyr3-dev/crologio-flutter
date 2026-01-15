import 'package:crologio/presentation/club_screen/club_controller.dart';

import '../../export.dart';

class ClubBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClubsController>(() => ClubsController());
  }
}
