import 'package:crologio/presentation/coach/dashboard/widget/hour_details_sheet.dart';
import 'package:crologio/export.dart';

class CalendarDayView extends GetView<CoachCalendarController> {
  CalendarDayView({super.key});

  // Track expanded time range
  final expandedTime = true.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CrologioTheme.backgroundColorLight,
      body: Obx(() {
        final selectedDate = controller.selectedDate.value;
        return _buildTimeSlotGrid(selectedDate);
      }),
    );
  }

  Widget _buildTimeSlotGrid(DateTime selectedDate) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(Insets.i16),
        child: Column(
          children: [
            _buildExpandButton(),
            SizedBox(height: Insets.i20),

            _buildGrid(selectedDate),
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

  Widget _buildGrid(DateTime selectedDate) {
    return Obx(() {
      final hours = expandedTime.value
          ? List.generate(24, (i) => i) // 0-23 (all 24 hours)
          : List.generate(16, (i) => i + 7); // 7-22 (default 16 hours)

      return GridView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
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
          return _buildHourSlot(context, selectedDate, hour);
        },
      );
    });
  }

  Widget _buildHourSlot(BuildContext context, DateTime date, int hour) {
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
        onTap: () =>
            _showHourDetails(context, hour, date, hourSchedules, freeTimes),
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
