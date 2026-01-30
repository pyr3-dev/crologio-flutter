import 'package:get/get.dart';
import 'invoice_model.dart';

class InvoiceController extends GetxController {
  final RxInt selectedTab = 0.obs; // 0=All,1=Sent,2=Unpaid,3=Paid
  final RxString search = ''.obs;

  final List<String> tabs = const ["All", "Sent", "Unpaid", "Paid"];

  final RxList<InvoiceModel> invoices = <InvoiceModel>[
    const InvoiceModel(
      name: "Joshua Justo",
      date: "Dec 20, 2025",
      time: "10:00 - 12:00",
      amount: 30,
      status: "Sent",
      avatar: "assets/images/person.png",
    ),
    const InvoiceModel(
      name: "Joshua Justo",
      date: "Dec 20, 2025",
      time: "10:00 - 12:00",
      amount: 30,
      status: "Unpaid",
      avatar: "assets/images/sec_person.png",
    ),
    const InvoiceModel(
      name: "Joshua Justo",
      date: "Dec 20, 2025",
      time: "10:00 - 12:00",
      amount: 30,
      status: "Paid",
      avatar: "assets/images/person.png",
    ),
  ].obs;

  List<InvoiceModel> get filteredInvoices {
    final q = search.value.toLowerCase().trim();
    final tab = tabs[selectedTab.value];

    return invoices.where((e) {
      final matchesSearch = q.isEmpty || e.name.toLowerCase().contains(q);
      final matchesTab = tab == "All" ? true : e.status == tab;
      return matchesSearch && matchesTab;
    }).toList();
  }

  void changeTab(int i) => selectedTab.value = i;
}
