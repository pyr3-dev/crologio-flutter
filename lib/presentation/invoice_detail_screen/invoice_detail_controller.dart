import 'package:crologio/export.dart';
import 'package:crologio/presentation/invoice_detail_screen/invoice_detail_model.dart';
import 'package:get/get.dart';

class InvoiceDetailController extends GetxController {
  late final InvoiceDetailModel invoice;

  @override
  void onInit() {
    super.onInit();

    // ✅ Static dummy data
    invoice = InvoiceDetailModel(
      coachName: "Joshua Justo",
      coachRole: "coach",
      coachEmail: "jjustoe04@gmail.com",
      coachAddress: "12 A\nwo10 bul",
      studentName: "Student Man",
      studentRole: "student",
      studentEmail: "jjustoe04@gmail.com",
      studentAddress: "12 A\nwo10 bul",
      invoiceId: "#CEB61847",
      date: "Dec 20, 2025",
      time: "10:00 - 12:00",
      amount: 30,
      sessionFee: 25.21,
      tax: 4.79,
      status: "Sent",
    );
  }

  void onMarkPaid() {
    Get.snackbar("Success", "Marked as paid!");
  }

  void onNotify() {
    Get.toNamed(AppRoutes.qrCode);
    // Get.snackbar("Notify", "Notification sent!");
  }

  void onChangeLogo() {
    Get.snackbar("Logo", "Change logo clicked!");
  }
}
