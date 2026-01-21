// lib/presentation/coach_dashboard/widgets/dashboard_stat_card.dart
import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../export.dart';
import 'package:shimmer/shimmer.dart';

import 'add_schedule_dialog.dart';
import 'hour_details_sheet.dart';

class DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final VoidCallback? onTap;
  final bool isLoading;

  const DashboardStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white, size: 24),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// lib/presentation/coach_dashboard/widgets/weekly_calendar.dart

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
          // Date navigation
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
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
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    DateFormat('EEEE, MMMM d, yyyy').format(selectedDate),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Vacation badge
          if (isVacation)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.beach_access, color: Colors.amber.shade700),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Vacation: ${vacationReason ?? "No sessions can be scheduled"}',
                      style: TextStyle(
                        color: Colors.amber.shade900,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: controller.toggleTimeExpansion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF02C7A8),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    controller.isTimeExpanded.value
                        ? 'Collapse Time'
                        : 'Expand Time',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () => _showAddScheduleDialog(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0284C7),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.add, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'Add Schedule',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Time slots grid
          _buildTimeSlots(context),

          const SizedBox(height: 16),

          // Students for today
          _buildStudentsList(context),
        ],
      );
    });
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
      final now = DateTime.now().toLocal();
      final isCurrentHour =
          controller.isSameDay(selectedDate.toLocal(), now.toLocal()) &&
          now.hour == hour;

      Color backgroundColor;
      Color borderColor;
      Color textColor;

      if (hourSchedules.isNotEmpty) {
        final firstSchedule = hourSchedules.first;
        if (firstSchedule.studentId != null) {
          final color = controller.getStudentColor(firstSchedule.studentId!);
          backgroundColor = color.withOpacity(0.1);
          borderColor = color;
          textColor = color;
        } else {
          backgroundColor = const Color(0xFF02C7A8).withOpacity(0.1);
          borderColor = const Color(0xFF02C7A8);
          textColor = const Color(0xFF02C7A8);
        }
      } else if (freeTimes.isNotEmpty) {
        backgroundColor = Colors.yellow.shade50;
        borderColor = Colors.yellow.shade700;
        textColor = Colors.yellow.shade900;
      } else {
        backgroundColor = Colors.grey.shade50;
        borderColor = Colors.grey.shade200;
        textColor = Colors.grey.shade600;
      }

      if (isCurrentHour) {
        borderColor = const Color(0xFF0284C7);
      }

      return GestureDetector(
        onTap: () => _showHourDetails(context, hour, hourSchedules, freeTimes),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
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
                style: TextStyle(
                  color: textColor,
                  fontWeight: isCurrentHour ? FontWeight.bold : FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              if (hourSchedules.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: borderColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    hourSchedules.length.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              if (freeTimes.isNotEmpty && hourSchedules.isEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade700,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Free',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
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
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text(
              'No students today',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Students',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: studentIds.map((studentId) {
              final color = controller.getStudentColor(studentId);
              final name = controller.getStudentName(studentId);

              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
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
                    const SizedBox(width: 8),
                    Text(
                      name.split(' ')[0],
                      style: TextStyle(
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
                    selectedDecoration: const BoxDecoration(
                      color: Color(0xFF0284C7),
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: const Color(0xFF0284C7).withOpacity(0.3),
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
    // Will implement in next part
    showDialog(
      context: context,
      builder: (context) =>
          AddScheduleDialog(initialDate: controller.selectedDate.value),
    );
  }
}
