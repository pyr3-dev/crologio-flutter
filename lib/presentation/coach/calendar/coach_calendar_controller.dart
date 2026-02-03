import 'package:crologio/export.dart';

enum CalendarViewType { day, week, month }

class CoachCalendarController extends GetxController {
  final _log = Logger('CoachCalendarController');

  // Get dashboard controller for shared data
  late CoachDashboardController _dashboardController;

  // Expose dashboard controller for views
  CoachDashboardController get dashboardController => _dashboardController;

  // View type
  final viewType = CalendarViewType.week.obs;

  // Calendar event controller
  final eventController = EventController();

  // Selected date for navigation
  final selectedDate = DateTime.now().obs;

  // Loading states
  final isLoadingSchedules = false.obs;

  // Local calendar data
  final calendarSchedules = <CalendarEventData>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initializeDashboardController();
    _setupListeners();
  }

  void _initializeDashboardController() {
    _dashboardController = Get.find<CoachDashboardController>();
    _syncSchedulesWithCalendar();
  }

  void _setupListeners() {
    // Listen to dashboard schedule changes
    ever(_dashboardController.schedules, (_) {
      _syncSchedulesWithCalendar();
    });
  }

  void _syncSchedulesWithCalendar() {
    try {
      calendarSchedules.clear();
      eventController.removeWhere((event) => true); // Clear all events

      for (final schedule in _dashboardController.schedules) {
        final eventData = _buildCalendarEvent(schedule);
        if (eventData != null) {
          calendarSchedules.add(eventData);
          eventController.add(eventData);
        }
      }

      _log.info('Synced ${calendarSchedules.length} schedules to calendar');
    } catch (e) {
      _log.severe('Error syncing schedules: $e');
    }
  }

  CalendarEventData? _buildCalendarEvent(ScheduleResponse schedule) {
    try {
      final startTime = schedule.scheduledAt.toLocal();
      final endTime = startTime.add(
        Duration(hours: schedule.hourDecimal.toInt()),
      );

      final studentName = schedule.studentId != null
          ? _dashboardController.getStudentName(schedule.studentId!)
          : 'Group Session';

      final color = schedule.studentId != null
          ? _dashboardController.getStudentColor(schedule.studentId!)
          : CrologioTheme.primaryColor;

      return CalendarEventData(
        date: startTime,
        title: studentName,
        startTime: startTime,
        endTime: endTime,
        description: _buildEventDescription(schedule),
        color: color,
      );
    } catch (e) {
      _log.warning('Error building calendar event: $e');
      return null;
    }
  }

  String _buildEventDescription(ScheduleResponse schedule) {
    final buffer = StringBuffer();

    if (schedule.studentId != null) {
      buffer.writeln(
        'Student: ${_dashboardController.getStudentName(schedule.studentId!)}',
      );
      buffer.writeln('Type: Individual Session');
    } else if (schedule.groupId != null) {
      buffer.writeln('Type: Group Session');
    }

    if (schedule.invoice != null) {
      buffer.writeln('Invoice: ${schedule.invoice!.status}');
    }

    return buffer.toString();
  }

  // View type switching
  void switchToDay() {
    viewType.value = CalendarViewType.day;
  }

  void switchToWeek() {
    viewType.value = CalendarViewType.week;
  }

  void switchToMonth() {
    viewType.value = CalendarViewType.month;
  }

  // Date navigation
  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  void goToToday() {
    selectedDate.value = DateTime.now();
  }

  void previousDay() {
    selectedDate.value = selectedDate.value.subtract(const Duration(days: 1));
  }

  void nextDay() {
    selectedDate.value = selectedDate.value.add(const Duration(days: 1));
  }

  void previousWeek() {
    selectedDate.value = selectedDate.value.subtract(const Duration(days: 7));
  }

  void nextWeek() {
    selectedDate.value = selectedDate.value.add(const Duration(days: 7));
  }

  void previousMonth() {
    final date = selectedDate.value;
    selectedDate.value = DateTime(date.year, date.month - 1, date.day);
  }

  void nextMonth() {
    final date = selectedDate.value;
    selectedDate.value = DateTime(date.year, date.month + 1, date.day);
  }

  // Get schedules for specific date
  List<ScheduleResponse> getSchedulesForDate(DateTime date) {
    return _dashboardController.getSchedulesForDate(date);
  }

  // Get schedules for hour
  List<ScheduleResponse> getSchedulesForHour(DateTime date, int hour) {
    return _dashboardController.getSchedulesForHour(date, hour);
  }

  // Get freetimes for hour
  List<FreetimeSlot> getFreetimesForHour(DateTime date, int hour) {
    return _dashboardController.getFreetimesForHour(date, hour);
  }

  // Schedule actions - delegate to dashboard
  Future<bool> addSchedule({
    required String coachId,
    required List<String> studentIds,
    required DateTime date,
    required int hour,
    required bool isRecurring,
    DateTime? endDate,
  }) async {
    return await _dashboardController.addSchedule(
      coachId: coachId,
      studentIds: studentIds,
      date: date,
      hour: hour,
      isRecurring: isRecurring,
      endDate: endDate,
    );
  }

  Future<bool> deleteSchedule(String scheduleId) async {
    return await _dashboardController.deleteSchedule(scheduleId);
  }

  Future<bool> deleteSelectedSchedules() async {
    return await _dashboardController.deleteSelectedSchedules();
  }

  Future<bool> createInvoiceForSchedule(String scheduleId) async {
    return await _dashboardController.createInvoiceForSchedule(scheduleId);
  }

  Future<bool> sendInvoice(String invoiceId, String scheduleId) async {
    return await _dashboardController.sendInvoice(invoiceId, scheduleId);
  }

  Future<bool> markInvoiceAsPaid(String invoiceId, String scheduleId) async {
    return await _dashboardController.markInvoiceAsPaid(invoiceId, scheduleId);
  }

  // Helper methods
  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  String getStudentName(String studentId) {
    return _dashboardController.getStudentName(studentId);
  }

  Color getStudentColor(String studentId) {
    return _dashboardController.getStudentColor(studentId);
  }

  bool isScheduleActioning(String scheduleId) {
    return _dashboardController.isScheduleActioning(scheduleId);
  }

  // Selection mode (reuse from dashboard)
  bool get isSelectionMode => _dashboardController.isSelectionMode.value;

  void toggleSelectionMode() {
    _dashboardController.toggleSelectionMode();
  }

  void toggleScheduleSelection(String scheduleId) {
    _dashboardController.toggleScheduleSelection(scheduleId);
  }

  void clearSelection() {
    _dashboardController.clearSelection();
  }

  List<String> get selectedScheduleIds =>
      _dashboardController.selectedScheduleIds.value;

  // Getters for view context
  String getViewTitle() {
    switch (viewType.value) {
      case CalendarViewType.day:
        return 'Day View';
      case CalendarViewType.week:
        return 'Week View';
      case CalendarViewType.month:
        return 'Month View';
    }
  }
}
