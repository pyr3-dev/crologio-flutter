import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:crologio/export.dart';
import 'add_schedule_dialog.dart';
import 'empty_widgets.dart';
import 'hour_details_sheet.dart';

class WeeklyCalendar extends GetView<CoachDashboardController> {
  const WeeklyCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selectedDate = controller.selectedDate.value;
      final isVacation = controller.isVacationDay(selectedDate);
      final vacationReason = controller.getVacationReason(selectedDate);

      return Column(
        children: [
          _buildDateNavigation(context),
          SizedBox(height: Insets.i16),
          if (isVacation) _buildVacationBadge(vacationReason),
          SizedBox(height: Insets.i16),
          _buildActionButtons(context),
          SizedBox(height: Insets.i16),
          _buildTimeSlots(context),
          SizedBox(height: Insets.i16),
          _buildStudentsList(context),
        ],
      );
    });
  }

  Widget _buildDateNavigation(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Insets.i16,
        vertical: Insets.i12,
      ),
      decoration: BoxDecoration(
        color: CrologioTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppRadius.r12),
        border: Border.all(color: CrologioTheme.outlineVariantColor),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: controller.previousDay,
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () => _showDatePicker(context),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: controller.nextDay,
          ),
          SizedBox(width: Insets.i12),
          Expanded(
            child: Text(
              DateFormat(
                'EEEE, MMMM d, yyyy',
              ).format(controller.selectedDate.value),
              style: CrologioTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVacationBadge(String? reason) {
    return Container(
      margin: EdgeInsets.only(bottom: Insets.i16),
      padding: EdgeInsets.symmetric(
        horizontal: Insets.i16,
        vertical: Insets.i12,
      ),
      decoration: BoxDecoration(
        color: CrologioTheme.warningColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.r12),
        border: Border.all(
          color: CrologioTheme.warningColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.beach_access, color: CrologioTheme.warningColor),
          SizedBox(width: Insets.i12),
          Expanded(
            child: Text(
              'Vacation: ${reason ?? "No sessions can be scheduled"}',
              style: CrologioTheme.bodyMedium.copyWith(
                color: CrologioTheme.warningColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: controller.toggleTimeExpansion,
            style: ElevatedButton.styleFrom(
              backgroundColor: CrologioTheme.primaryColor,
              foregroundColor: CrologioTheme.onPrimaryColor,
              padding: EdgeInsets.symmetric(vertical: Insets.i12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r8),
              ),
            ),
            child: Text(
              controller.isTimeExpanded.value ? 'Collapse Time' : 'Expand Time',
              style: CrologioTheme.labelLarge.copyWith(
                color: CrologioTheme.onPrimaryColor,
              ),
            ),
          ),
        ),
        SizedBox(width: Insets.i12),
        ElevatedButton(
          onPressed: () => _showAddScheduleDialog(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: CrologioTheme.primaryColor,
            foregroundColor: CrologioTheme.onPrimaryColor,
            padding: EdgeInsets.symmetric(
              horizontal: Insets.i20,
              vertical: Insets.i12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r8),
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.add, size: 20),
              SizedBox(width: Insets.i8),
              Text(
                'Add Schedule',
                style: CrologioTheme.labelLarge.copyWith(
                  color: CrologioTheme.onPrimaryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSlots(BuildContext context) {
    return Obx(() {
      final hours = controller.isTimeExpanded.value
          ? List.generate(24, (i) => i)
          : List.generate(16, (i) => i + 7);

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.6,
        ),
        itemCount: hours.length,
        itemBuilder: (context, index) {
          final hour = hours[index];
          return _buildHourSlot(context, hour);
        },
      );
    });
  }

  Widget _buildHourSlot(BuildContext context, int hour) {
    return Obx(() {
      final selectedDate = controller.selectedDate.value;
      final hourSchedules = controller.getSchedulesForHour(selectedDate, hour);
      final freeTimes = controller.getFreetimesForHour(selectedDate, hour);
      final now = DateTime.now();
      final isCurrentHour =
          controller.isSameDay(selectedDate, now) && now.hour == hour;

      Color backgroundColor;
      Color borderColor;
      Color textColor;

      if (hourSchedules.isNotEmpty) {
        final firstSchedule = hourSchedules.first;
        if (firstSchedule.studentId != null) {
          final color = controller.getStudentColor(firstSchedule.studentId!);
          backgroundColor = color.withValues(alpha: 0.1);
          borderColor = color;
          textColor = color;
        } else {
          backgroundColor = CrologioTheme.primaryColor.withValues(alpha: 0.1);
          borderColor = CrologioTheme.primaryColor;
          textColor = CrologioTheme.primaryColor;
        }
      } else if (freeTimes.isNotEmpty) {
        backgroundColor = CrologioTheme.warningColor.withValues(alpha: 0.1);
        borderColor = CrologioTheme.warningColor;
        textColor = CrologioTheme.warningColor;
      } else {
        backgroundColor = CrologioTheme.surfaceVariantColor;
        borderColor = CrologioTheme.outlineVariantColor;
        textColor = CrologioTheme.onSurfaceVariantColor;
      }

      if (isCurrentHour) {
        borderColor = CrologioTheme.primaryColor;
      }

      return GestureDetector(
        onTap: () => _showHourDetails(context, hour, hourSchedules, freeTimes),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppRadius.r10),
            border: Border.all(
              color: borderColor,
              width: isCurrentHour ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${hour.toString().padLeft(2, '0')}:00',
                style: CrologioTheme.labelMedium.copyWith(
                  color: textColor,
                  fontWeight: isCurrentHour ? FontWeight.bold : FontWeight.w600,
                ),
              ),
              if (hourSchedules.isNotEmpty)
                Container(
                  margin: EdgeInsets.only(top: Insets.i4),
                  padding: EdgeInsets.symmetric(
                    horizontal: Insets.i8,
                    vertical: Insets.i2,
                  ),
                  decoration: BoxDecoration(
                    color: borderColor,
                    borderRadius: BorderRadius.circular(AppRadius.r10),
                  ),
                  child: Text(
                    hourSchedules.length.toString(),
                    style: CrologioTheme.labelSmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              if (freeTimes.isNotEmpty && hourSchedules.isEmpty)
                Container(
                  margin: EdgeInsets.only(top: Insets.i4),
                  padding: EdgeInsets.symmetric(
                    horizontal: Insets.i6,
                    vertical: Insets.i2,
                  ),
                  decoration: BoxDecoration(
                    color: CrologioTheme.warningColor,
                    borderRadius: BorderRadius.circular(AppRadius.r10),
                  ),
                  child: Text(
                    'Free',
                    style: CrologioTheme.labelSmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildStudentsList(BuildContext context) {
    return Obx(() {
      final selectedDate = controller.selectedDate.value;
      final daySchedules = controller.getSchedulesForDate(selectedDate);

      final studentIds = <String>{};
      for (final schedule in daySchedules) {
        if (schedule.studentId != null) {
          studentIds.add(schedule.studentId!);
        }
      }

      if (studentIds.isEmpty) {
        return Container(
          padding: EdgeInsets.all(Insets.i16),
          decoration: BoxDecoration(
            color: CrologioTheme.surfaceVariantColor,
            borderRadius: BorderRadius.circular(AppRadius.r12),
          ),
          child: Center(
            child: Text(
              'No students today',
              style: CrologioTheme.bodyMedium.copyWith(
                color: CrologioTheme.onSurfaceVariantColor,
              ),
            ),
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Students', style: CrologioTheme.titleMedium),
          SizedBox(height: Insets.i12),
          Wrap(
            spacing: Insets.i12,
            runSpacing: Insets.i12,
            children: studentIds.map((studentId) {
              final color = controller.getStudentColor(studentId);
              final name = controller.getStudentName(studentId);

              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Insets.i12,
                  vertical: Insets.i8,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.r20),
                  border: Border.all(color: color),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: Insets.i8),
                    Text(
                      name.split(' ')[0],
                      style: CrologioTheme.labelMedium.copyWith(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      );
    });
  }

  void _showDatePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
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
            Expanded(
              child: Obx(
                () => TableCalendar(
                  firstDay: DateTime(2020),
                  lastDay: DateTime(2030),
                  focusedDay: controller.selectedDate.value,
                  selectedDayPredicate: (day) =>
                      controller.isSameDay(day, controller.selectedDate.value),
                  onDaySelected: (selectedDay, focusedDay) {
                    controller.selectDate(selectedDay);
                    Navigator.pop(context);
                  },
                  calendarStyle: CalendarStyle(
                    selectedDecoration: BoxDecoration(
                      color: CrologioTheme.primaryColor,
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: CrologioTheme.primaryColor.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showHourDetails(
    BuildContext context,
    int hour,
    List<ScheduleResponse> schedules,
    List<FreetimeSlot> freeTimes,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => HourDetailsSheet(
        hour: hour,
        date: controller.selectedDate.value,
        schedules: schedules,
        freeTimes: freeTimes,
      ),
    );
  }

  void _showAddScheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) =>
          AddScheduleDialog(initialDate: controller.selectedDate.value),
    );
  }
}

class StatisticsSection extends GetView<CoachDashboardController> {
  const StatisticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final stats = controller.stats.value;
      final isLoading = controller.isLoadingStats.value;

      if (isLoading) {
        return _buildShimmer();
      }

      if (stats == null) {
        return EmptyStateWidget(
          icon: Icons.error_outline,
          title: 'Oops! Something went wrong',
          description: 'Failed to load statistics',
          onRetry: () => controller.fetchStats(),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("This Week's Statistics", style: CrologioTheme.headlineSmall),
          SizedBox(height: Insets.i16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: Insets.i12,
            crossAxisSpacing: Insets.i12,
            childAspectRatio: 1.4,
            children: [
              _buildStatCard(
                'Monthly Income',
                '€${stats.monthlyIncome.toStringAsFixed(2)}',
                CrologioTheme.primaryColor,
                Icons.euro,
              ),
              _buildStatCard(
                'Weekly Income',
                '€${stats.weeklyPrice.toStringAsFixed(2)}',
                CrologioTheme.tertiaryColor,
                Icons.euro,
              ),
            ],
          ),
          SizedBox(height: Insets.i32),
          Text('Invoice Status', style: CrologioTheme.headlineSmall),
          SizedBox(height: Insets.i16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: Insets.i12,
            crossAxisSpacing: Insets.i12,
            childAspectRatio: 1.4,
            children: [
              _buildStatCard(
                'Paid Invoices',
                stats.totalPaid.toInt().toString(),
                CrologioTheme.primaryColor,
                Icons.check_circle,
              ),
              _buildStatCard(
                'Unpaid Invoices',
                stats.totalUnpaid.toInt().toString(),
                CrologioTheme.tertiaryColor,
                Icons.warning_amber,
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildStatCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: EdgeInsets.all(Insets.i16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.r16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: CrologioTheme.onPrimaryColor.withValues(alpha: 0.8),
                size: 20,
              ),
              SizedBox(width: Insets.i8),
              Expanded(
                child: Text(
                  title,
                  style: CrologioTheme.labelMedium.copyWith(
                    color: CrologioTheme.onPrimaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  value,
                  style: CrologioTheme.headlineMedium.copyWith(
                    color: CrologioTheme.onPrimaryColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: CrologioTheme.onPrimaryColor,
                size: 24,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LoadingShimmer(height: 24, width: 200),
        SizedBox(height: Insets.i16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: Insets.i12,
          crossAxisSpacing: Insets.i12,
          childAspectRatio: 1.4,
          children: List.generate(4, (index) => LoadingShimmer()),
        ),
      ],
    );
  }
}
