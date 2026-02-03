import 'package:crologio/presentation/coach/dashboard/widget/add_schedule_dialog.dart';
import 'package:crologio/export.dart';
import 'widgets/calendar_day_view.dart';
import 'widgets/calendar_week_view.dart';
import 'widgets/calendar_month_view.dart';

class CoachCalendarScreen extends GetView<CoachCalendarController> {
  const CoachCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CoachDrawer(),
      backgroundColor: CrologioTheme.backgroundColorLight,
      body: Column(
        children: [
          _buildCalendarHeader(),
          Expanded(
            child: Obx(() {
              switch (controller.viewType.value) {
                case CalendarViewType.day:
                  return CalendarDayView();
                case CalendarViewType.week:
                  return CalendarWeekView();
                case CalendarViewType.month:
                  return const CalendarMonthView();
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader() {
    return Container(
      decoration: BoxDecoration(
        color: CrologioTheme.primaryColor,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppRadius.r24),
        ),
      ),
      child: Column(
        children: [
          GlobalAppbar(title: 'Calendar'),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Insets.i20,
              vertical: Insets.i16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildViewSelector(),
                SizedBox(height: Insets.i16),
                _buildDateNavigation(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewSelector() {
    return Container(
      padding: EdgeInsets.all(Insets.i6),
      decoration: BoxDecoration(
        color: CrologioTheme.onPrimaryColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.r12),
      ),
      child: Row(
        children: [
          _buildViewButton(
            'Day',
            CalendarViewType.day,
            Icons.calendar_view_day,
          ),
          SizedBox(width: Insets.i6),
          _buildViewButton(
            'Week',
            CalendarViewType.week,
            Icons.calendar_view_week,
          ),
          SizedBox(width: Insets.i6),
          _buildViewButton(
            'Month',
            CalendarViewType.month,
            Icons.calendar_view_month,
          ),
        ],
      ),
    );
  }

  Widget _buildViewButton(String label, CalendarViewType type, IconData icon) {
    return Expanded(
      child: Obx(() {
        final isActive = controller.viewType.value == type;
        return InkWell(
          onTap: () {
            switch (type) {
              case CalendarViewType.day:
                controller.switchToDay();
              case CalendarViewType.week:
                controller.switchToWeek();
              case CalendarViewType.month:
                controller.switchToMonth();
            }
          },
          borderRadius: BorderRadius.circular(AppRadius.r10),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: Insets.i12,
              vertical: Insets.i10,
            ),
            decoration: BoxDecoration(
              color: isActive
                  ? CrologioTheme.onPrimaryColor
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.r10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: isActive
                      ? CrologioTheme.primaryColor
                      : CrologioTheme.onPrimaryColor,
                ),
                SizedBox(width: Insets.i6),
                Text(
                  label,
                  style: CrologioTheme.labelMedium.copyWith(
                    color: isActive
                        ? CrologioTheme.primaryColor
                        : CrologioTheme.onPrimaryColor,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildDateNavigation() {
    return Row(
      children: [
        Expanded(
          child: Obx(() {
            final displayText = _getDateDisplayText();
            return Container(
              padding: EdgeInsets.symmetric(
                horizontal: Insets.i14,
                vertical: Insets.i12,
              ),
              decoration: BoxDecoration(
                color: CrologioTheme.onPrimaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.r12),
              ),
              child: Text(
                displayText,
                style: CrologioTheme.titleMedium.copyWith(
                  color: CrologioTheme.onPrimaryColor,
                ),
              ),
            );
          }),
        ),
        SizedBox(width: Insets.i12),
        _buildNavButton(Icons.chevron_left, () => _previousPeriod()),
        SizedBox(width: Insets.i8),
        _buildNavButton(Icons.today, controller.goToToday),
        SizedBox(width: Insets.i8),
        _buildNavButton(Icons.chevron_right, () => _nextPeriod()),
      ],
    );
  }

  Widget _buildNavButton(IconData icon, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppRadius.r10),
      child: Container(
        padding: EdgeInsets.all(Insets.i10),
        decoration: BoxDecoration(
          color: CrologioTheme.onPrimaryColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppRadius.r10),
        ),
        child: Icon(icon, color: CrologioTheme.onPrimaryColor, size: 20),
      ),
    );
  }

  String _getDateDisplayText() {
    final selected = controller.selectedDate.value;

    switch (controller.viewType.value) {
      case CalendarViewType.day:
        return '${selected.day} ${_getMonthName(selected.month)} ${selected.year}';

      case CalendarViewType.week:
        final weekStart = selected.subtract(
          Duration(days: selected.weekday - 1),
        );
        final weekEnd = weekStart.add(const Duration(days: 6));
        return '${weekStart.day} - ${weekEnd.day} ${_getMonthName(weekEnd.month)}';

      case CalendarViewType.month:
        return '${_getMonthName(selected.month)} ${selected.year}';
    }
  }

  void _previousPeriod() {
    switch (controller.viewType.value) {
      case CalendarViewType.day:
        controller.previousDay();
      case CalendarViewType.week:
        controller.previousWeek();
      case CalendarViewType.month:
        controller.previousMonth();
    }
  }

  void _nextPeriod() {
    switch (controller.viewType.value) {
      case CalendarViewType.day:
        controller.nextDay();
      case CalendarViewType.week:
        controller.nextWeek();
      case CalendarViewType.month:
        controller.nextMonth();
    }
  }

  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }
}
