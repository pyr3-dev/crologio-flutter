import 'package:crologio/export.dart';

class InvoiceController extends GetxController {
  final _log = Logger('InvoiceController');

  final RxString search = ''.obs;
  final RxString selectedFilter = 'All'.obs;
  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);

  final List<String> filterOptions = const [
    "All",
    "Unpaid",
    "Paid",
    "Email Sent",
  ];
  final RxList<InvoiceResponse> invoices = <InvoiceResponse>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInvoices();
  }

  /// Fetch invoices from API
  Future<void> _loadInvoices() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;

      final userData = getStorageService.getUserData();
      final coachId = userData?.id;
      if (coachId == null) {
        throw Exception('Coach ID not found');
      }

      _log.info('InvoiceController: Fetching invoices for coach: $coachId');

      final responses = await invoiceApiClient.fetchInvoicesByCoachId(coachId);

      _log.info('InvoiceController: ${responses.length} invoices fetched');

      invoices.assignAll(responses);
    } catch (e) {
      _log.severe('InvoiceController: Failed to fetch invoices', e);
      errorMessage.value = 'Failed to load invoices. Please try again.';
      ShowCustomToast().showErrorToast(description: errorMessage.value!);
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresh invoices
  Future<void> refreshInvoices() async {
    await _loadInvoices();
  }

  List<InvoiceResponse> get filteredInvoices {
    final searchQuery = search.value.trim().toLowerCase();

    return invoices.where((invoice) {
      // Apply filter
      if (selectedFilter.value != 'All' &&
          invoice.displayStatus != selectedFilter.value) {
        return false;
      }

      // Apply search
      if (searchQuery.isNotEmpty) {
        return invoice.studentName.toLowerCase().contains(searchQuery);
      }

      return true;
    }).toList();
  }

  void setFilter(String filter) => selectedFilter.value = filter;
}
