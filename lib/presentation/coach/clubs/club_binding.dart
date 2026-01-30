import 'package:crologio/presentation/coach/clubs/club_controller.dart';

import 'package:crologio/export.dart';

class ClubBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClubsController>(() => ClubsController());
  }
}
