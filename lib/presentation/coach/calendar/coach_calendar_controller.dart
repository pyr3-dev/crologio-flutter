import 'package:crologio/export.dart';

enum CalendarViewType { day, week, month }

class CoachCalendarController extends GetxController {
  final viewType = CalendarViewType.week.obs;

  final eventController = EventController();

  void switchToDay() => viewType.value = CalendarViewType.day;
  void switchToWeek() => viewType.value = CalendarViewType.week;
  void switchToMonth() => viewType.value = CalendarViewType.month;

  @override
  void onInit() {
    super.onInit();

    // Example event
    eventController.add(
      CalendarEventData(
        date: DateTime(2025, 12, 24),
        title: "Training",
        startTime: DateTime(2025, 12, 24, 13),
        endTime: DateTime(2025, 12, 24, 14),
      ),
    );
  }
}

/* 


import 'package:crologio/export.dart';

enum CalendarView { day ,week, month }

class CoachCalendarController extends GetxController {
  final view = CalendarView.week.obs;
  final currentDate = DateTime(2025, 12, 24).obs;

  void switchToDay() => view.value = CalendarView.day;
  void switchToWeek() => view.value = CalendarView.week;
  void switchToMonth() => view.value = CalendarView.month;

  void next() {
    currentDate.value = view.value == CalendarView.day
        ? currentDate.value.add(const Duration(days: 1))
        : view.value == CalendarView.week
        ? currentDate.value.add(const Duration(days: 7))
        : DateTime(currentDate.value.year, currentDate.value.month + 1, 1);
  }

  void previous() {
    currentDate.value = view.value == CalendarView.day
        ? currentDate.value.subtract(const Duration(days: 1))
        : view.value == CalendarView.week
        ? currentDate.value.subtract(const Duration(days: 7))
        : DateTime(currentDate.value.year, currentDate.value.month - 1, 1);
  }

  String get headerTitle {
    switch (view.value) {
      case CalendarView.day:
        return DateFormat('EEEE, MMM d, yyyy').format(currentDate.value);
      case CalendarView.week:
        final start = currentDate.value;
        final end = start.add(const Duration(days: 2));
        return '${DateFormat('MMM d').format(start)} - ${DateFormat('MMM d, yyyy').format(end)}';
      case CalendarView.month:
        return DateFormat('MMMM yyyy').format(currentDate.value);
    }
  }
  String get viewTitle {
    switch (view.value) {
      case CalendarView.day:
        return 'Day View';
      case CalendarView.week:
        return 'Week View';
      case CalendarView.month:
        return 'Month View';
    }
  }
} */
