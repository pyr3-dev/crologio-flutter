// lib/presentation/coach_dashboard/coach_dashboard_screen_v2.dart
import '../../../export.dart';
import 'widget/add_schedule_dialog.dart';
import 'widget/dashboard_stat_card.dart';
import 'widget/todays_sessions_sheet.dart';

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
                  Obx(() {
                    if (controller.notificationCount.value == 0) {
                      return const SizedBox();
                    }
                    return Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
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
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.refreshAll,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dashboard',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Top Metrics
              _buildTopMetrics(),

              const SizedBox(height: 24),
              const Text(
                'Trainer Calendar',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),

              // Weekly Calendar
              const WeeklyCalendar(),

              const SizedBox(height: 32),

              // Statistics Section
              const StatisticsSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopMetrics() {
    return Obx(() {
      final isLoading =
          controller.isLoadingSchedules.value ||
          controller.isLoadingStudents.value;

      return GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.25,
        children: [
          DashboardStatCard(
            title: 'Students',
            value: controller.totalStudents.toString(),
            color: const Color(0xFF223A5E),
            isLoading: isLoading,
            onTap: () => _showStudentsList(),
          ),
          DashboardStatCard(
            title: "Today's Sessions",
            value: controller.todaySessionsCount.toString(),
            color: const Color(0xFF3A1536),
            isLoading: isLoading,
            onTap: () => _showTodaysSessions(),
          ),
          DashboardStatCard(
            title: 'Upcoming Sessions',
            value: controller.upcomingSessionsCount.toString(),
            color: const Color(0xFF223A5E),
            isLoading: isLoading,
            onTap: () => _showUpcomingSessions(),
          ),
          DashboardStatCard(
            title: 'Total Hours of Month',
            value: controller.monthSessionsCount.toString(),
            color: const Color(0xFF3A1536),
            isLoading: isLoading,
            onTap: () => _showMonthSessions(),
          ),
        ],
      );
    });
  }

  void _showStudentsList() {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.7),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Icon(Icons.people, color: Color(0xFF0284C7)),
                  const SizedBox(width: 12),
                  const Text(
                    'Students List',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: Obx(() {
                final students = controller.students;

                if (students.isEmpty) {
                  return const Center(child: Text('No students found'));
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: students.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final student = students[index];
                    final color = student.trainingColor != null
                        ? Color(
                            int.parse(
                              student.trainingColor!.replaceFirst('#', '0xFF'),
                            ),
                          )
                        : const Color(0xFF02C7A8);

                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${student.firstName[0]}${student.lastName[0]}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${student.firstName} ${student.lastName}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (student.email != null)
                                  Text(
                                    student.email!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _showTodaysSessions() {
    Get.bottomSheet(TodaysSessionsSheet(), isScrollControlled: true);
  }

  void _showUpcomingSessions() {
    Get.bottomSheet(UpcomingSessionsSheet(), isScrollControlled: true);
  }

  void _showMonthSessions() {
    Get.bottomSheet(MonthSessionsSheet(), isScrollControlled: true);
  }
}
