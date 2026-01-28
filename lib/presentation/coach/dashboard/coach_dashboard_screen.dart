import 'package:crologio/export.dart';
import 'widget/dashboard_stat_card.dart';
import 'widget/empty_widgets.dart';
import 'widget/month_session_sheet.dart';
import 'widget/todays_sessions_sheet.dart';
import 'widget/upcoming_session_sheet.dart';
import 'widget/weekly_calendar.dart';

class CoachDashboardScreen extends GetView<CoachDashboardController> {
  const CoachDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CoachDrawer(),
      backgroundColor: CrologioTheme.backgroundColorLight,
      appBar: AppBar(
        backgroundColor: CrologioTheme.primaryColor,
        elevation: 0,
        title: Text(
          'Dashboard',
          style: CrologioTheme.titleLarge.copyWith(
            color: CrologioTheme.onPrimaryColor,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: Insets.i12),
            child: GestureDetector(
              onTapDown: (details) {
                controller.openProfileMenu(details.globalPosition);
              },
              child: Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: CrologioTheme.onPrimaryColor,
                    child: Icon(
                      Icons.person,
                      color: CrologioTheme.primaryColor,
                    ),
                  ),
                  Obx(() {
                    if (controller.notificationCount.value == 0) {
                      return const SizedBox();
                    }
                    return Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: EdgeInsets.all(Insets.i4),
                        decoration: BoxDecoration(
                          color: CrologioTheme.errorColor,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          controller.notificationCount.value.toString(),
                          style: CrologioTheme.labelSmall.copyWith(
                            color: Colors.white,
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
        color: CrologioTheme.primaryColor,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(Insets.i16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dashboard',
                style: CrologioTheme.displaySmall.copyWith(fontSize: 24),
              ),
              SizedBox(height: Insets.i16),
              _buildTopMetrics(),
              SizedBox(height: Insets.i24),
              Text(
                'Trainer Calendar',
                style: CrologioTheme.displaySmall.copyWith(fontSize: 24),
              ),
              SizedBox(height: Insets.i24),
              const WeeklyCalendar(),
              SizedBox(height: Insets.i32),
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
        mainAxisSpacing: Insets.i12,
        crossAxisSpacing: Insets.i12,
        childAspectRatio: 1.25,
        children: [
          DashboardStatCard(
            title: 'Students',
            value: controller.totalStudents.toString(),
            color: CrologioTheme.primaryColor,
            isLoading: isLoading,
            onTap: () => _showStudentsList(),
          ),
          DashboardStatCard(
            title: "Today's Sessions",
            value: controller.todaySessionsCount.toString(),
            color: CrologioTheme.tertiaryColor,
            isLoading: isLoading,
            onTap: () => _showTodaysSessions(),
          ),
          DashboardStatCard(
            title: 'Upcoming Sessions',
            value: controller.weekSessionsCount.toString(),
            color: CrologioTheme.primaryColor,
            isLoading: isLoading,
            onTap: () => _showUpcomingSessions(),
          ),
          DashboardStatCard(
            title: 'Total Hours of Month',
            value: controller.monthSessionsCount.toString(),
            color: CrologioTheme.tertiaryColor,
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
        decoration: BoxDecoration(
          color: CrologioTheme.surfaceColor,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.r20),
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: Insets.i12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: CrologioTheme.outlineVariantColor,
                borderRadius: BorderRadius.circular(AppRadius.r2),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Insets.i20),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(Insets.i10),
                    decoration: BoxDecoration(
                      color: CrologioTheme.primaryContainerColor,
                      borderRadius: BorderRadius.circular(AppRadius.r12),
                    ),
                    child: Icon(
                      Icons.people,
                      color: CrologioTheme.primaryColor,
                    ),
                  ),
                  SizedBox(width: Insets.i12),
                  Text('Students List', style: CrologioTheme.headlineSmall),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: Obx(() {
                final students = controller.students;

                if (students.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.people_outline,
                    title: 'No Students',
                    description: 'No students found',
                  );
                }

                return ListView.separated(
                  padding: EdgeInsets.all(Insets.i20),
                  itemCount: students.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: Insets.i12),
                  itemBuilder: (context, index) {
                    final student = students[index];
                    final color = student.trainingColor != null
                        ? Color(
                            int.parse(
                              student.trainingColor!.replaceFirst('#', '0xFF'),
                            ),
                          )
                        : CrologioTheme.primaryColor;

                    return Container(
                      padding: EdgeInsets.all(Insets.i16),
                      decoration: BoxDecoration(
                        color: CrologioTheme.surfaceColor,
                        borderRadius: BorderRadius.circular(AppRadius.r12),
                        border: Border.all(
                          color: CrologioTheme.outlineVariantColor,
                        ),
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
                                style: CrologioTheme.labelLarge.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: Insets.i12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${student.firstName} ${student.lastName}',
                                  style: CrologioTheme.titleMedium,
                                ),
                                if (student.email != null)
                                  Text(
                                    student.email!,
                                    style: CrologioTheme.bodySmall.copyWith(
                                      color:
                                          CrologioTheme.onSurfaceVariantColor,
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
