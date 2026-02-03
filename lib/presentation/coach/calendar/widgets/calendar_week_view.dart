import 'package:crologio/presentation/coach/dashboard/widget/hour_details_sheet.dart';
import 'package:intl/intl.dart';
import 'package:crologio/export.dart';

class CalendarWeekView extends GetView<CoachCalendarController> {
  CalendarWeekView({super.key});

  // Track expanded time range
  final expandedTime = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CrologioTheme.backgroundColorLight,
      body: Obx(() {
        final selectedDate = controller.selectedDate.value;
        final weekStart = selectedDate.subtract(
          Duration(days: selectedDate.weekday - 1),
        );

        return _buildWeekGrid(context, weekStart);
      }),
    );
  }

  Widget _buildWeekGrid(BuildContext context, DateTime weekStart) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(Insets.i16),
        child: Column(
          children: [
            _buildExpandButton(),
            SizedBox(height: Insets.i12),
            _buildWeekDayHeaders(
              List.generate(7, (i) => weekStart.add(Duration(days: i))),
            ),
            SizedBox(height: Insets.i12),
            _buildTimeSlotTable(
              context,
              List.generate(7, (i) => weekStart.add(Duration(days: i))),
            ),
            SizedBox(height: Insets.i20),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandButton() {
    return Obx(() {
      return ElevatedButton(
        onPressed: () => expandedTime.value = !expandedTime.value,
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              expandedTime.value ? Icons.expand_less : Icons.expand_more,
              size: 20,
            ),
            SizedBox(width: Insets.i8),
            Text(
              expandedTime.value ? 'Collapse Time' : 'Expand Time',
              style: CrologioTheme.labelLarge.copyWith(
                color: CrologioTheme.onPrimaryColor,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildWeekDayHeaders(List<DateTime> weekDates) {
    return Container(
      decoration: BoxDecoration(
        color: CrologioTheme.primaryColor,
        borderRadius: BorderRadius.circular(AppRadius.r16),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: Insets.i6,
        vertical: Insets.i12,
      ),
      child: Row(
        children: [
          // Time column placeholder (to align with time column below)
          SizedBox(
            width: 60,
            child: Text(
              'Time',
              textAlign: TextAlign.center,
              style: CrologioTheme.labelSmall.copyWith(
                color: CrologioTheme.onPrimaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: Insets.i6),
          // Day columns
          ...List.generate(7, (index) {
            final date = weekDates[index];
            final isToday = controller.isSameDay(date, DateTime.now());
            final isSelected = controller.isSameDay(
              date,
              controller.selectedDate.value,
            );

            return Expanded(
              child: GestureDetector(
                onTap: () => controller.selectDate(date),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Insets.i8,
                    vertical: Insets.i10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? CrologioTheme.onPrimaryColor
                        : isToday
                        ? CrologioTheme.onPrimaryColor.withValues(alpha: 0.2)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.r12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        DateFormat('EEE').format(date).toUpperCase(),
                        style: CrologioTheme.labelSmall.copyWith(
                          color: isSelected
                              ? CrologioTheme.primaryColor
                              : CrologioTheme.onPrimaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: Insets.i4),
                      Text(
                        date.day.toString(),
                        style: CrologioTheme.titleMedium.copyWith(
                          color: isSelected
                              ? CrologioTheme.primaryColor
                              : CrologioTheme.onPrimaryColor,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTimeSlotTable(BuildContext context, List<DateTime> weekDates) {
    return Obx(() {
      final hours = expandedTime.value
          ? List.generate(24, (i) => i) // 0-23 (all 24 hours)
          : List.generate(16, (i) => i + 7); // 7-22 (default 16 hours)
      return Column(
        children: hours.map((hour) {
          return Padding(
            padding: EdgeInsets.only(bottom: Insets.i12),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: Insets.i6,
                vertical: Insets.i12,
              ),
              decoration: BoxDecoration(
                color: CrologioTheme.surfaceColor,
                borderRadius: BorderRadius.circular(AppRadius.r12),
                border: Border.all(
                  color: CrologioTheme.outlineVariantColor.withValues(
                    alpha: 0.3,
                  ),
                ),
              ),
              child: Row(
                children: [
                  // Time column
                  SizedBox(
                    width: 45,
                    child: Text(
                      '${hour.toString().padLeft(2, '0')}:00',
                      textAlign: TextAlign.center,
                      style: CrologioTheme.labelSmall.copyWith(
                        color: CrologioTheme.onSurfaceVariantColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(width: Insets.i6),
                  // Day cells
                  ...List.generate(7, (dayIndex) {
                    final date = weekDates[dayIndex];
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: Insets.i4),
                        child: _buildWeekDaySlot(context, date, hour),
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        }).toList(),
      );
    });
  }

  Widget _buildWeekDaySlot(BuildContext context, DateTime date, int hour) {
    return Obx(() {
      final hourSchedules = controller.getSchedulesForHour(date, hour);
      final freeTimes = controller.dashboardController.getFreetimesForHour(
        date,
        hour,
      );
      final now = DateTime.now();
      final isCurrentHour = controller.isSameDay(date, now) && now.hour == hour;

      Color backgroundColor;
      Color borderColor;

      if (hourSchedules.isNotEmpty) {
        final firstSchedule = hourSchedules.first;
        if (firstSchedule.studentId != null) {
          final color = controller.getStudentColor(firstSchedule.studentId!);
          backgroundColor = color.withValues(alpha: 0.1);
          borderColor = color;
        } else {
          backgroundColor = CrologioTheme.primaryColor.withValues(alpha: 0.1);
          borderColor = CrologioTheme.primaryColor;
        }
      } else if (freeTimes.isNotEmpty) {
        backgroundColor = CrologioTheme.warningColor.withValues(alpha: 0.1);
        borderColor = CrologioTheme.warningColor;
      } else {
        backgroundColor = CrologioTheme.surfaceVariantColor;
        borderColor = CrologioTheme.outlineVariantColor;
      }

      if (isCurrentHour) {
        borderColor = CrologioTheme.primaryColor;
      }

      return GestureDetector(
        onTap: () =>
            _showHourDetails(context, hour, date, hourSchedules, freeTimes),
        child: Container(
          constraints: BoxConstraints(
            minHeight: 45, // Minimum height for cells
          ),
          padding: EdgeInsets.all(Insets.i8),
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
              if (hourSchedules.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Insets.i6,
                    vertical: Insets.i2,
                  ),
                  decoration: BoxDecoration(
                    color: borderColor,
                    borderRadius: BorderRadius.circular(AppRadius.r8),
                  ),
                  child: Text(
                    hourSchedules.length.toString(),
                    textAlign: TextAlign.center,
                    style: CrologioTheme.labelSmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                )
              else if (freeTimes.isNotEmpty)
                Center(
                  child: Text(
                    'F',
                    style: CrologioTheme.labelSmall.copyWith(
                      color: CrologioTheme.warningColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }

  void _showHourDetails(
    BuildContext context,
    int hour,
    DateTime date,
    List<ScheduleResponse> schedules,
    List<FreetimeSlot> freeTimes,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => HourDetailsSheet(
        hour: hour,
        date: date,
        schedules: schedules,
        freeTimes: freeTimes,
      ),
    );
  }
}
