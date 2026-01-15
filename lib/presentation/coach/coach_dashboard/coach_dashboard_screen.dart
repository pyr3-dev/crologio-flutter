import '../../../export.dart';

class CoachDashboardScreen extends GetView<CoachDashboardController> {
  const CoachDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CoachDrawer(), 
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F4C66),
        elevation: 0,

        title: const Text('Dashboard'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTapDown: (details) {
                controller.openProfileMenu(details.globalPosition);
              },
              child: Stack(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Obx(() {
                      if (controller.notificationCount.value == 0) {
                        return const SizedBox();
                      }
                      return Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          controller.notificationCount.value.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],

      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dashboard',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            /// TOP METRICS
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.25,
              children: [
                StatCard(
                  title: 'Schüler',
                  value: controller.studentsCount,
                  color: const Color(0xFF223A5E),
                ),
                StatCard(
                  title: 'Heutige\nTrainingseinheiten',
                  value: controller.todaySessions,
                  color: const Color(0xFF3A1536),
                ),
                StatCard(
                  title: 'Trainingseinheiten\nder Woche',
                  value: controller.weekSessions,
                  color: const Color(0xFF223A5E),
                ),
                StatCard(
                  title: 'Gesamtstunden des\nMonats',
                  value: controller.monthHours,
                  color: const Color(0xFF3A1536),
                ),
              ],
            ),

            const SizedBox(height: 32),

            /// TRAINER CALENDAR HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Trainer Calendar',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: controller.extendTime,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text('Zeit erweitern'),
                    ),
                    const SizedBox(width: 8),
                    FloatingActionButton(
                      mini: true,
                      backgroundColor: Colors.greenAccent,
                      onPressed: controller.addSession,
                      child: const Icon(Icons.add, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// DATE CONTROLS
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: controller.previousDay,
                ),
                const Icon(Icons.calendar_month),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: controller.nextDay,
                ),
              ],
            ),

            Obx(
              () => Text(
                controller.formattedDate.value,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),

            const SizedBox(height: 16),

            /// TIME SLOTS
            Obx(
              () => GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.6,
                ),
                itemCount: controller.timeSlots.length,
                itemBuilder: (context, index) {
                  final slot = controller.timeSlots[index];
                  final isSelected = slot.isSelected.value;

                  return GestureDetector(
                    onTap: () => controller.selectSlot(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.redAccent.withOpacity(0.2)
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            slot.time,
                            style: TextStyle(
                              color: isSelected ? Colors.blue : Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (isSelected)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _tag('A', Colors.green),
                                const SizedBox(width: 4),
                                _tag('B', Colors.purple),
                              ],
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            /// WEEK STATS
            const Text(
              "This Week's Statistics",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                StatCard(
                  title: 'Monthly Income',
                  value: controller.monthIncome,
                  color: const Color(0xFF223A5E),
                ),
                StatCard(
                  title: 'Weekly Income',
                  value: controller.weekIncome,
                  color: const Color(0xFF3A1536),
                ),
              ],
            ),

            const SizedBox(height: 32),

            /// INVOICE STATUS
            const Text(
              'Invoice status',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                StatCard(
                  title: 'Paid Invoices',
                  value: controller.paidInvoices,
                  color: const Color(0xFF223A5E),
                ),
                StatCard(
                  title: 'Unpaid Invoices',
                  value: controller.unpaidInvoices,
                  color: const Color(0xFF3A1536),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _tag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
