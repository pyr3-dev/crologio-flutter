// import 'package:crologio/presentation/invoice_detail_screen/invoice_detail_controller.dart';
// import 'package:get/get.dart';

// class InvoiceDetailBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => InvoiceDetailController());
//   }
// }

import 'package:get/get.dart';
import 'invoice_detail_controller.dart';

class InvoiceDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InvoiceDetailController());
  }
}
