import 'package:crologio/export.dart';
import 'package:get/get.dart';

class QrCodeController extends GetxController {
  void onGenerate() {
    Get.toNamed(AppRoutes.setting);
    // UI only
  }

  void onShare() {
    // UI only
  }
}
