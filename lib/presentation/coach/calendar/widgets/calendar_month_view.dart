import 'package:intl/intl.dart';
import 'package:crologio/export.dart';

class CalendarMonthView extends GetView<CoachCalendarController> {
  const CalendarMonthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CrologioTheme.backgroundColorLight,
      body: Obx(() {
        final selectedDate = controller.selectedDate.value;
        return _buildMonthCalendar(context, selectedDate);
      }),
    );
  }

  Widget _buildMonthCalendar(BuildContext context, DateTime selectedDate) {
    final firstDay = DateTime(selectedDate.year, selectedDate.month, 1);
    final lastDay = DateTime(selectedDate.year, selectedDate.month + 1, 0);
    final daysInMonth = lastDay.day;
    final startingWeekday = firstDay.weekday;

    final days = <DateTime>[];
    // Add empty days for previous month
    for (int i = 1; i < startingWeekday; i++) {
      days.add(firstDay.subtract(Duration(days: startingWeekday - i)));
    }
    // Add days of current month
    for (int i = 1; i <= daysInMonth; i++) {
      days.add(DateTime(selectedDate.year, selectedDate.month, i));
    }
    // Add remaining days to fill grid
    int remainingDays = 42 - days.length;
    for (int i = 1; i <= remainingDays; i++) {
      days.add(lastDay.add(Duration(days: i)));
    }

    return Padding(
      padding: EdgeInsets.all(Insets.i16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildWeekdayHeader(),
            SizedBox(height: Insets.i20),
            GridView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemCount: days.length,
              itemBuilder: (context, index) => Obx(
                () => _buildCalendarDay(context, days[index], selectedDate),
              ),
            ),
            SizedBox(height: Insets.i20),
          ],
        ),
      ),
    );
  }

  Widget _buildWeekdayHeader() {
    const weekDays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

    return Container(
      decoration: BoxDecoration(
        color: CrologioTheme.primaryColor,
        borderRadius: BorderRadius.circular(AppRadius.r12),
      ),
      child: Row(
        children: weekDays.map((day) {
          return Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: Insets.i20,
                horizontal: Insets.i4,
              ),
              child: Text(
                day,
                textAlign: TextAlign.center,
                style: CrologioTheme.labelMedium.copyWith(
                  color: CrologioTheme.onPrimaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCalendarDay(
    BuildContext context,
    DateTime date,
    DateTime selectedMonth,
  ) {
    final isCurrentMonth =
        date.month == selectedMonth.month && date.year == selectedMonth.year;
    final isToday = controller.isSameDay(date, DateTime.now());
    final schedules = controller.getSchedulesForDate(date);

    return GestureDetector(
      onTap: isCurrentMonth ? () => _showDayAllDetails(context, date) : null,
      child: Container(
        decoration: BoxDecoration(
          color: isCurrentMonth
              ? (isToday ? CrologioTheme.primaryContainerColor : Colors.white)
              : CrologioTheme.surfaceVariantColor,
          borderRadius: BorderRadius.circular(AppRadius.r12),
          border: Border.all(
            color: isToday
                ? CrologioTheme.primaryColor
                : CrologioTheme.outlineVariantColor.withValues(alpha: 0.3),
            width: isToday ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(Insets.i8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    date.day.toString(),
                    style: CrologioTheme.labelMedium.copyWith(
                      color: isCurrentMonth
                          ? CrologioTheme.onSurfaceColor
                          : CrologioTheme.onSurfaceVariantColor,
                      fontWeight: isToday ? FontWeight.bold : FontWeight.w500,
                    ),
                  ),
                  if (schedules.isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: Insets.i6,
                        vertical: Insets.i2,
                      ),
                      decoration: BoxDecoration(
                        color: CrologioTheme.primaryColor,
                        borderRadius: BorderRadius.circular(AppRadius.r6),
                      ),
                      child: Text(
                        '${schedules.length}',
                        style: CrologioTheme.labelSmall.copyWith(
                          color: CrologioTheme.onPrimaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (isToday)
              Positioned(
                top: Insets.i4,
                right: Insets.i4,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: CrologioTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showDayAllDetails(BuildContext context, DateTime date) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildDayDetailsSheet(context, date),
    );
  }

  Widget _buildDayDetailsSheet(BuildContext context, DateTime date) {
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height * 0.85),
      decoration: BoxDecoration(
        color: CrologioTheme.surfaceColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r24),
        ),
      ),
      child: Column(
        children: [
          _buildDayDetailsHeader(date),
          const Divider(height: 1),
          Expanded(child: Obx(() => _buildDayAllContent(context, date))),
          _buildDayActionButtons(context, date),
        ],
      ),
    );
  }

  Widget _buildDayDetailsHeader(DateTime date) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Insets.i20,
        Insets.i16,
        Insets.i20,
        Insets.i16,
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(Insets.i10),
            decoration: BoxDecoration(
              color: CrologioTheme.primaryContainerColor,
              borderRadius: BorderRadius.circular(AppRadius.r12),
            ),
            child: Icon(
              Icons.calendar_today,
              color: CrologioTheme.primaryColor,
              size: 24,
            ),
          ),
          SizedBox(width: Insets.i12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('EEEE, MMMM d, yyyy').format(date),
                  style: CrologioTheme.headlineSmall,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Get.back(),
          ),
        ],
      ),
    );
  }

  Widget _buildDayAllContent(BuildContext context, DateTime date) {
    final schedules = controller.getSchedulesForDate(date.toLocal());

    // Group schedules by hour
    final groupedByHour = <int, List<ScheduleResponse>>{};
    for (final schedule in schedules) {
      final hour = schedule.scheduledAt.toLocal().hour;
      groupedByHour.putIfAbsent(hour, () => []).add(schedule);
    }

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(Insets.i16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Schedules Section
            if (schedules.isNotEmpty) ...[
              Text(
                'Schedules (${schedules.length})',
                style: CrologioTheme.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: Insets.i12),
              ..._buildSchedulesByHour(context, groupedByHour),
              SizedBox(height: Insets.i20),
            ] else ...[
              Container(
                padding: EdgeInsets.all(Insets.i16),
                decoration: BoxDecoration(
                  color: CrologioTheme.surfaceVariantColor,
                  borderRadius: BorderRadius.circular(AppRadius.r12),
                ),
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: Insets.i24),
                    child: Column(
                      children: [
                        Icon(
                          Icons.event_busy,
                          size: 48,
                          color: CrologioTheme.onSurfaceVariantColor,
                        ),
                        SizedBox(height: Insets.i12),
                        Text(
                          'No Schedules',
                          style: CrologioTheme.bodyMedium.copyWith(
                            color: CrologioTheme.onSurfaceVariantColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: Insets.i20),
            ],

            // Freetime Section
            _buildFreetimeSection(context, date),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSchedulesByHour(
    BuildContext context,
    Map<int, List<ScheduleResponse>> groupedByHour,
  ) {
    final sortedHours = groupedByHour.keys.toList()..sort();

    return sortedHours.expand((hour) {
      final hourSchedules = groupedByHour[hour]!;
      return [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: Insets.i12,
            vertical: Insets.i8,
          ),
          decoration: BoxDecoration(
            color: CrologioTheme.primaryContainerColor,
            borderRadius: BorderRadius.circular(AppRadius.r10),
          ),
          child: Text(
            '${hour.toString().padLeft(2, '0')}:00',
            style: CrologioTheme.labelMedium.copyWith(
              color: CrologioTheme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: Insets.i10),
        ...hourSchedules.map(
          (schedule) => Padding(
            padding: EdgeInsets.only(bottom: Insets.i12),
            child: ScheduleCard(schedule: schedule),
          ),
        ),
        SizedBox(height: Insets.i16),
      ];
    }).toList();
  }

  Widget _buildFreetimeSection(BuildContext context, DateTime date) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildFreetimeList(date)],
    );
  }

  Widget _buildFreetimeList(DateTime date) {
    return Obx(() {
      // Get all freetimes for this day
      final allDayFreeimes = <FreetimeSlot>[];
      for (int hour = 0; hour < 24; hour++) {
        final freetimes = controller.dashboardController.getFreetimesForHour(
          date,
          hour,
        );
        allDayFreeimes.addAll(freetimes);
      }

      if (allDayFreeimes.isEmpty) {
        return Container(
          padding: EdgeInsets.all(Insets.i16),
          decoration: BoxDecoration(
            color: CrologioTheme.surfaceVariantColor,
            borderRadius: BorderRadius.circular(AppRadius.r12),
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: Insets.i24),
              child: Column(
                children: [
                  Icon(
                    Icons.event_busy,
                    size: 48,
                    color: CrologioTheme.onSurfaceVariantColor,
                  ),
                  SizedBox(height: Insets.i12),
                  Text(
                    'No free time slots',
                    style: CrologioTheme.bodyMedium.copyWith(
                      color: CrologioTheme.onSurfaceVariantColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }

      return Column(
        children: allDayFreeimes
            .map(
              (freetime) => Container(
                margin: EdgeInsets.only(bottom: Insets.i10),
                padding: EdgeInsets.symmetric(
                  horizontal: Insets.i14,
                  vertical: Insets.i12,
                ),
                decoration: BoxDecoration(
                  color: CrologioTheme.warningColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.r10),
                  border: Border.all(color: CrologioTheme.warningColor),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.free_cancellation,
                      color: CrologioTheme.warningColor,
                      size: 20,
                    ),
                    SizedBox(width: Insets.i12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Free Time Slot',
                            style: CrologioTheme.labelMedium.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            DateFormat('HH:mm').format(freetime.date.toLocal()),
                            style: CrologioTheme.bodySmall.copyWith(
                              color: CrologioTheme.onSurfaceVariantColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color: CrologioTheme.warningColor,
                      ),
                      onPressed: () => controller.dashboardController
                          .removeFreetime(freetime.id),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 36,
                        minHeight: 36,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      );
    });
  }

  Widget _buildDayActionButtons(BuildContext context, DateTime date) {
    return Container(
      padding: EdgeInsets.all(Insets.i16),
      decoration: BoxDecoration(
        color: CrologioTheme.surfaceColor,
        border: Border(
          top: BorderSide(
            color: CrologioTheme.outlineVariantColor.withValues(alpha: 0.3),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                Get.back();
                _showAddScheduleDialog(context, date);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: CrologioTheme.primaryColor,
                foregroundColor: CrologioTheme.onPrimaryColor,
                padding: EdgeInsets.symmetric(vertical: Insets.i12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.r8),
                ),
              ),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add Schedule'),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddScheduleDialog(BuildContext context, DateTime date) {
    showDialog(
      context: context,
      builder: (context) => AddScheduleDialog(initialDate: date),
    );
  }
}
