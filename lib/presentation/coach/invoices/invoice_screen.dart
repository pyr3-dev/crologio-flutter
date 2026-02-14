import 'invoice_controller.dart';
import 'package:crologio/export.dart';

class InvoiceScreen extends GetView<InvoiceController> {
  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBaseScreen(
      drawer: const CoachDrawer(),
      appBar: const GlobalAppbar(title: 'Invoices'),
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _HeaderSection(),
          _FilterSection(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return _LoadingState();
              }

              if (controller.errorMessage.value != null) {
                return RefreshIndicator(
                  onRefresh: controller.refreshInvoices,
                  child: _ErrorState(
                    message: controller.errorMessage.value!,
                    onRetry: controller.refreshInvoices,
                  ),
                );
              }

              final list = controller.filteredInvoices;

              if (list.isEmpty) {
                return RefreshIndicator(
                  onRefresh: controller.refreshInvoices,
                  child: _EmptyState(),
                );
              }

              return RefreshIndicator(
                onRefresh: controller.refreshInvoices,
                child: SafeArea(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final item = list[index];
                      return _invoiceCard(context: context, item: item);
                    },
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _invoiceCard({
    required BuildContext context,
    required InvoiceResponse item,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            blurRadius: 18,
            offset: const Offset(0, 10),
            color: Colors.black.withValues(alpha: .06),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        item.studentName,
                        style: context.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 8),

                      _rowIconText(
                        iconPath: "assets/images/Calendar.png",
                        text: item.formattedDate,
                      ),
                      const SizedBox(height: 6),

                      _rowIconText(
                        iconPath: "assets/images/squareClock.png",
                        text: item.formattedTime,
                      ),
                      const SizedBox(height: 6),

                      Row(
                        children: [
                          Image.asset(
                            "assets/images/Euro_black.png",
                            height: 18,
                            width: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            item.amount,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 18),

                          // Status
                          Image.asset(
                            "assets/images/ConnectionStatusOn.png",
                            height: 18,
                            width: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            item.displayStatus,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: item.displayStatus == "Paid"
                                  ? Colors.green
                                  : item.displayStatus == "Unpaid"
                                  ? Colors.red
                                  : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ✅ Bottom Blue Footer
          Container(
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              color: Color(0xFF204C66),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRoutes.invoiceDetail, arguments: item);
                  },
                  child: Container(
                    height: 34,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF68F5A0),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/Info.png",
                          height: 16,
                          width: 16,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "Details",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _rowIconText({required String iconPath, required String text}) {
    return Row(
      children: [
        Image.asset(iconPath, height: 18, width: 18, fit: BoxFit.contain),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

/// Header section with search
class _HeaderSection extends GetView<InvoiceController> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: const BoxDecoration(
        color: Color(0xFF1E4B66),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
      ),
      child: Container(
        height: 46,
        decoration: const BoxDecoration(color: Colors.white),
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey),
            Expanded(
              child: CustomTextField(
                onChanged: (v) => controller.search.value = v,
                hintText: "Search invoices...",
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Filter section with invoice status filters
class _FilterSection extends GetView<InvoiceController> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(
          () => Row(
            children: controller.filterOptions
                .map(
                  (filter) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(filter),
                      checkmarkColor: Colors.white,
                      selected: controller.selectedFilter.value == filter,
                      onSelected: (_) => controller.setFilter(filter),
                      backgroundColor: Colors.grey.shade200,
                      selectedColor: const Color(0xFF1E4B66),
                      labelStyle: TextStyle(
                        color: controller.selectedFilter.value == filter
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}

/// Loading state widget
class _LoadingState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularAnimationIndicator(
            size: 50,
            color: CrologioTheme.primaryColor,
          ),
        ],
      ),
    );
  }
}

/// Error state widget
class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
              const SizedBox(height: 16),
              Text(
                'Error Loading Invoices',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E4B66),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Empty state widget
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.receipt_outlined,
                size: 64,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                'No Invoices Found',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Try adjusting your filters or search',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
