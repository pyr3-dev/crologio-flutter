import 'package:crologio/export.dart';

class InvoiceDetailController extends GetxController {
  final _log = Logger('InvoiceDetailController');

  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);
  final invoice = Rx<InvoiceResponse?>(null);
  final userData = Rx<Map<String, dynamic>?>(null);

  @override
  void onInit() {
    super.onInit();
    invoice.value = Get.arguments as InvoiceResponse?;
    if (invoice.value != null) {
      _loadUserData();
    }
  }

  /// Fetch user data from API
  Future<void> _loadUserData() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;

      final inv = invoice.value;
      if (inv == null) {
        throw Exception('Invoice not found');
      }

      _log.info(
        'InvoiceDetailController: Fetching user data for coach: ${inv.coachId}',
      );

      userData.value = await invoiceApiClient.fetchUserById(inv.coachId);

      _log.info('InvoiceDetailController: User data loaded');
    } catch (e) {
      _log.severe('InvoiceDetailController: Failed to fetch user data', e);
      errorMessage.value = 'Failed to load invoice details. Please try again.';
      ShowCustomToast().showErrorToast(description: errorMessage.value!);
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresh data
  Future<void> refreshInvoices() async {
    await _loadUserData();
  }

  void onMarkPaid() {
    Get.snackbar("Success", "Marked as paid!");
  }

  void onNotify() {
    Get.toNamed(AppRoutes.qrCode);
  }

  void onChangeLogo() {
    Get.snackbar("Logo", "Change logo clicked!");
  }
}
