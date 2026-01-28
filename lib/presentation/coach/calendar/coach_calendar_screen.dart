import 'package:crologio/export.dart';

class CoachCalendarScreen extends GetView<CoachCalendarController> {
  const CoachCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CalendarControllerProvider(
      controller: controller.eventController,
      child: Scaffold(
        drawer: CoachDrawer(),
        backgroundColor: Colors.white,
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(180),
          child: CalendarHeader(),
        ),
        body: Obx(() {
          switch (controller.viewType.value) {
            case CalendarViewType.day:
              return _dayView();
            case CalendarViewType.week:
              return _weekView();
            case CalendarViewType.month:
              return _monthView();
          }
        }),
      ),
    );
  }

  Widget _dayView() {
    return DayView(
      minDay: DateTime(2025, 1, 1),
      maxDay: DateTime(2026, 12, 31),
      initialDay: DateTime(2025, 12, 24),
      heightPerMinute: 1,
      showHalfHours: true,
    );
  }

  Widget _weekView() {
    return WeekView(
      minDay: DateTime(2025, 1, 1),
      maxDay: DateTime(2026, 12, 31),
      initialDay: DateTime(2025, 12, 24),
      heightPerMinute: 1,
      showHalfHours: true,
      startDay: WeekDays.monday,
    );
  }

  Widget _monthView() {
    return MonthView(
      minMonth: DateTime(2025, 1),
      maxMonth: DateTime(2026, 12),
      initialMonth: DateTime(2025, 12),
    );
  }
}

/* import 'package:crologio/export.dart';

class CoachCalendarScreen extends GetView<CoachCalendarController> {
  const CoachCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(160),
        child: CalendarHeader(),
      ),
      body: Obx(() {
        switch (controller.view.value) {
          case CalendarView.day:
            return const DayView();
          case CalendarView.week:
            return const WeekView();
          case CalendarView.month:
            return const MonthView();
        }
      }),

    );
  }
}
 */
