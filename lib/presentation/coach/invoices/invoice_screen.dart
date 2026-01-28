import 'package:crologio/presentation/coach/drawer/coach_drawer.dart';
import 'package:crologio/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'invoice_controller.dart';

class InvoiceScreen extends GetView<InvoiceController> {
  InvoiceScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CoachDrawer(),
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Column(
          children: [
            _topHeader(context),
            const SizedBox(height: 18),

            // Expanded(
            //   child: Obx(() {
            //     final list = controller.filteredInvoices;

            //     return ListView.separated(
            //       padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            //       itemCount: list.length,
            //       separatorBuilder: (_, __) => const SizedBox(height: 14),
            //       itemBuilder: (_, i) => invoiceCard(context, item: list[i]),
            //     );
            //   }),
            // ),
            Expanded(
              child: Obx(() {
                final list = controller.filteredInvoices;

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final item = list[index];

                    return invoiceCard(context: context, item: item);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  /* ------------------------- TOP HEADER WIDGET ------------------------- */

  Widget _topHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: const BoxDecoration(
        color: Color(0xFF1F4C67),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              InkWell(
                onTap: () => _scaffoldKey.currentState?.openDrawer(),
                child: const Icon(Icons.menu, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Text(
                "Invoices",
                style: context.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),

              // profile avatar + badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  const CircleAvatar(
                    radius: 23,
                    child: Icon(Icons.person_add_alt_1),
                  ),
                  Positioned(
                    right: -3,
                    bottom: -3,
                    child: Container(
                      height: 20,
                      width: 20,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          "1",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Search
          Container(
            height: 46,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              // borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.grey),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    onChanged: (v) => controller.search.value = v,
                    decoration: const InputDecoration(
                      hintText: "Search invoices...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Tabs
          Obx(() {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(controller.tabs.length, (i) {
                final active = controller.selectedTab.value == i;

                return GestureDetector(
                  onTap: () => controller.changeTab(i),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 8,
                      right: 8,
                      bottom: 4,
                    ),
                    child: Text(
                      controller.tabs[i],
                      style: context.textTheme.headlineSmall?.copyWith(
                        color: active ? Colors.white : Colors.white70,
                        fontSize: 16,
                        // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }),
            );
          }),
        ],
      ),
    );
  }

  /* ------------------------- INVOICE CARD WIDGET ------------------------- */

  Widget invoiceCard({
    required BuildContext context,
    required dynamic item, // InvoiceUIModel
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
          // ✅ Top White Area
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                CircleAvatar(
                  radius: 50,

                  backgroundImage: AssetImage(item.avatar),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        item.name,
                        style: context.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 8),

                      _rowIconText(
                        // icon: Icons.calendar_month,
                        iconPath: "assets/images/Calendar.png",
                        text: item.date,
                      ),
                      const SizedBox(height: 6),

                      _rowIconText(
                        iconPath: "assets/images/squareClock.png",
                        text: item.time,
                      ),
                      const SizedBox(height: 6),

                      Row(
                        children: [
                          // const Icon(Icons.monetization_on, size: 16),
                          Image.asset(
                            "assets/images/Euro_black.png",
                            height: 18,
                            width: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${item.amount}",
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
                            "${item.status}",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2F80ED),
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
                    Get.toNamed(
                      AppRoutes.invoiceDetail,
                    ); // Get.snackbar("Connect", "Request sent to ${club.title}");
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
                        // Icon(Icons.lock, size: 16, color: Colors.black),
                        Image.asset(
                          "assets/images/Info.png",
                          height: 16,
                          width: 16,
                        ),
                        SizedBox(width: 8),
                        Text(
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

  // Widget _invoiceCard(BuildContext context, {required dynamic item}) {
  //   final status = item.status.toString();

  //   final statusColor = status == "Paid"
  //       ? Colors.green
  //       : status == "Unpaid"
  //           ? Colors.red
  //           : Colors.blue;

  //   return Container(
  //     padding: const EdgeInsets.all(14),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(16),
  //       boxShadow: [
  //         BoxShadow(
  //           blurRadius: 14,
  //           offset: const Offset(0, 8),
  //           color: Colors.black.withValues(alpha: .05),
  //         ),
  //       ],
  //     ),
  //     child: Row(
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       children: [
  //         CircleAvatar(
  //           radius: 28,
  //           backgroundColor: const Color(0xFFEAF0F5),
  //           backgroundImage: AssetImage(item.avatar),
  //         ),
  //         const SizedBox(width: 12),

  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 item.name,
  //                 style: const TextStyle(
  //                   fontSize: 16,
  //                   fontWeight: FontWeight.w800,
  //                 ),
  //               ),
  //               const SizedBox(height: 8),

  //               Row(
  //                 children: [
  //                   const Icon(Icons.calendar_month, size: 14),
  //                   const SizedBox(width: 6),
  //                   Text(item.date, style: const TextStyle(fontSize: 12)),
  //                 ],
  //               ),
  //               const SizedBox(height: 4),

  //               Row(
  //                 children: [
  //                   const Icon(Icons.access_time, size: 14),
  //                   const SizedBox(width: 6),
  //                   Text(item.time, style: const TextStyle(fontSize: 12)),
  //                 ],
  //               ),
  //               const SizedBox(height: 4),

  //               Row(
  //                 children: [
  //                   const Icon(Icons.attach_money, size: 14),
  //                   Text(
  //                     "${item.amount}",
  //                     style: const TextStyle(fontSize: 12),
  //                   ),
  //                   const SizedBox(width: 10),
  //                   Icon(Icons.circle, size: 8, color: statusColor),
  //                   const SizedBox(width: 6),
  //                   Text(
  //                     status,
  //                     style: context.textTheme.headlineSmall?.copyWith(
  //                         fontWeight: FontWeight.w400,
  //                         color: Colors.black,
  //                         // fontSize: 18,
  //                       ),
  //                   ),
  //                 ],
  //               ),
  //             ],
  //           ),
  //         ),

  //         const SizedBox(width: 16),

  //         _detailsButton(),
  //       ],
  //     ),
  //   );
  // }

  /* ------------------------- DETAILS BUTTON ------------------------- */

  // ignore: unused_element
  Widget _detailsButton() {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1F4C67),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Icon(Icons.check_circle, size: 16, color: Colors.green),
          SizedBox(width: 6),
          Text(
            "Details",
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
