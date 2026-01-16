import 'package:crologio/presentation/qr_code_screen/qr_code_controller.dart';
import 'package:get/get.dart';

class QrCodeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(QrCodeController());
  }
}
