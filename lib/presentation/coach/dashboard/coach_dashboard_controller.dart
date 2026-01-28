import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:intl/intl.dart';
import 'package:crologio/export.dart';

class CoachDashboardController extends GetxController {
  final _log = Logger('CoachDashboardController');

  // Loading states
  final isLoadingSchedules = false.obs;
  final isLoadingStats = false.obs;
  final isLoadingStudents = false.obs;
  final isLoadingFreeTimes = false.obs;
  final errorMessage = ''.obs;
  final isPerformingAction = false.obs;

  // Action tracking - tracks which specific schedule is being acted upon
  final actioningScheduleId = Rx<String?>(null);
  final Rx<String> currentAction = Rx<String>('');

  // Data
  final schedules = <ScheduleResponse>[].obs;
  final students = <Student>[].obs;
  final vacations = <Vacation>[].obs;
  final freeTimes = <FreetimeSlot>[].obs;
  final stats = Rx<DashboardStats?>(null);

  // Selected date for calendar
  final selectedDate = DateTime.now().obs;

  // Expanded time slots (7am-10pm by default)
  final isTimeExpanded = false.obs;

  // Notification count
  final notificationCount = 1.obs;

  @override
  void onInit() {
    super.onInit();
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    await Future.wait([
      fetchSchedules(),
      fetchStudents(),
      fetchStats(),
      fetchFreeTimes(),
    ]);
  }

  Future<void> fetchSchedules() async {
    try {
      isLoadingSchedules.value = true;
      errorMessage.value = '';

      schedules.value = await coachDashboardApiClient.getSchedules();
      _log.info('Fetched ${schedules.length} schedules');
    } catch (e) {
      _log.severe('Error fetching schedules: $e');
      errorMessage.value = 'Failed to load schedules';
      ShowCustomToast().showErrorToast(description: 'Failed to load schedules');
    } finally {
      isLoadingSchedules.value = false;
    }
  }

  Future<bool> addSchedule({
    required String coachId,
    required List<String> studentIds,
    required DateTime date,
    required int hour,
    required bool isRecurring,
    DateTime? endDate,
  }) async {
    try {
      isPerformingAction.value = true;

      if (isRecurring && endDate != null) {
        await coachDashboardApiClient.addRecurringSchedule(
          coachId: coachId,
          studentIds: studentIds,
          startDate: date,
          endDate: endDate,
          hour: hour,
          timezone: DateTime.now().toLocal().timeZoneName,
        );
      } else {
        await coachDashboardApiClient.addSingleSchedule(
          coachId: coachId,
          studentIds: studentIds,
          date: date,
          timezone: DateTime.now().toLocal().timeZoneName,
        );
      }

      await fetchSchedules();

      ShowCustomToast().showSuccessToast(
        description:
            '${isRecurring ? 'Recurring schedule' : 'Schedule'} added successfully',
      );
      return true;
    } catch (e) {
      _log.severe('Error adding schedule: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to add schedule');
      return false;
    } finally {
      isPerformingAction.value = false;
    }
  }

  Future<void> fetchFreeTimes() async {
    try {
      isLoadingFreeTimes.value = true;
      errorMessage.value = '';

      freeTimes.value = await coachDashboardApiClient.getFreetimesByMonth(
        selectedDate.value.year,
        selectedDate.value.month,
      );

      _log.info('Fetched ${freeTimes.length} free times');
    } catch (e) {
      _log.severe('Error fetching free times: $e');
      errorMessage.value = 'Failed to load free times';
      ShowCustomToast().showErrorToast(
        description: 'Failed to load free times',
      );
    } finally {
      isLoadingFreeTimes.value = false;
    }
  }

  Future<void> fetchStudents() async {
    try {
      isLoadingStudents.value = true;
      students.value = await coachDashboardApiClient.getStudents();

      _log.info('Fetched ${students.length} students');
    } catch (e) {
      _log.severe('Error fetching students: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to load students');
    } finally {
      isLoadingStudents.value = false;
    }
  }

  Future<void> fetchStats() async {
    try {
      isLoadingStats.value = true;
      final userId = getStorageService.getUserData()?.id;
      if (userId != null) {
        stats.value = await coachDashboardApiClient.getSummary(userId);
      }
    } catch (e) {
      _log.severe('Error fetching stats: $e');
      ShowCustomToast().showErrorToast(
        description: 'Failed to load statistics',
      );
    } finally {
      isLoadingStats.value = false;
    }
  }

  // Calendar helpers
  List<ScheduleResponse> getSchedulesForDate(DateTime date) {
    return schedules.where((schedule) {
      return isSameDay(schedule.scheduledAt.toLocal(), date.toLocal());
    }).toList();
  }

  List<ScheduleResponse> getSchedulesForHour(DateTime date, int hour) {
    return schedules.where((schedule) {
      return isSameDay(schedule.scheduledAt.toLocal(), date.toLocal()) &&
          schedule.scheduledAt.toLocal().hour == hour;
    }).toList();
  }

  List<FreetimeSlot> getFreetimesForHour(DateTime date, int hour) {
    return freeTimes.where((ft) {
      return isSameDay(ft.date.toLocal(), date.toLocal()) &&
          ft.date.toLocal().hour == hour;
    }).toList();
  }

  bool isVacationDay(DateTime date) {
    return vacations.any((vacation) {
      return date.isAfter(
            vacation.startDate.subtract(const Duration(days: 1)),
          ) &&
          date.isBefore(vacation.endDate.add(const Duration(days: 1)));
    });
  }

  String? getVacationReason(DateTime date) {
    final vacation = vacations.firstWhereOrNull((v) {
      return date.isAfter(v.startDate.subtract(const Duration(days: 1))) &&
          date.isBefore(v.endDate.add(const Duration(days: 1)));
    });
    return vacation?.description ?? vacation?.title;
  }

  // Stats calculations
  int get totalStudents => students.length;

  int get todaySessionsCount {
    final today = DateTime.now();
    final todaySchedules = getSchedulesForDate(today);
    return getRealTotalHours(todaySchedules);
  }

  int get weekSessionsCount {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 6));

    final weekSchedules = schedules.where((schedule) {
      return schedule.scheduledAt.isAfter(weekStart) &&
          schedule.scheduledAt.isBefore(weekEnd.add(const Duration(days: 1)));
    }).toList();

    return getRealTotalHours(weekSchedules);
  }

  int get upcomingSessionsCount {
    final now = DateTime.now();
    final upcomingSchedules = schedules.where((schedule) {
      return schedule.scheduledAt.isAfter(now);
    }).toList();

    return getRealTotalHours(upcomingSchedules);
  }

  int getRealTotalHours(List<ScheduleResponse> scheduleList) {
    final seenTimestamps = <String>{};

    for (final schedule in scheduleList) {
      final timestamp = DateFormat(
        'yyyy-MM-dd-HH-mm',
      ).format(schedule.scheduledAt);
      seenTimestamps.add(timestamp);
    }

    return seenTimestamps.length;
  }

  final selectedMonth = DateTime.now().obs;

  int getMonthSessionsCount(DateTime month) {
    final monthSchedules = schedules.where((schedule) {
      return schedule.scheduledAt.month == month.month &&
          schedule.scheduledAt.year == month.year;
    }).toList();

    return getRealTotalHours(monthSchedules);
  }

  int get monthSessionsCount => getMonthSessionsCount(DateTime.now());

  // Navigation
  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  void previousDay() {
    selectedDate.value = selectedDate.value.subtract(const Duration(days: 1));
  }

  void nextDay() {
    selectedDate.value = selectedDate.value.add(const Duration(days: 1));
  }

  void goToToday() {
    selectedDate.value = DateTime.now();
  }

  void toggleTimeExpansion() {
    isTimeExpanded.value = !isTimeExpanded.value;
  }

  // Selection state
  final selectedScheduleIds = <String>[].obs;
  final isSelectionMode = false.obs;

  void toggleSelectionMode() {
    isSelectionMode.value = !isSelectionMode.value;
    if (!isSelectionMode.value) {
      selectedScheduleIds.clear();
    }
  }

  void toggleScheduleSelection(String scheduleId) {
    if (selectedScheduleIds.contains(scheduleId)) {
      selectedScheduleIds.remove(scheduleId);
    } else {
      selectedScheduleIds.add(scheduleId);
    }
  }

  void selectAllSchedules(List<String> scheduleIds) {
    selectedScheduleIds.value = scheduleIds;
  }

  void clearSelection() {
    selectedScheduleIds.clear();
    isSelectionMode.value = false;
  }

  // Check if a specific schedule is being acted upon
  bool isScheduleActioning(String scheduleId) {
    return actioningScheduleId.value == scheduleId;
  }

  // Check if any action is in progress
  bool get isAnyActionInProgress => actioningScheduleId.value != null;

  // Action: Create Invoice
  Future<bool> createInvoiceForSchedule(String scheduleId) async {
    try {
      actioningScheduleId.value = scheduleId;
      currentAction.value = 'Creating invoice...';

      await coachDashboardApiClient.createInvoiceForSchedule(scheduleId);
      await fetchSchedules();
      fetchStats();
      ShowCustomToast().showSuccessToast(
        description: 'Invoice created successfully',
      );
      return true;
    } catch (e) {
      _log.severe('Error creating invoice: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to create invoice');
      return false;
    } finally {
      actioningScheduleId.value = null;
      currentAction.value = '';
    }
  }

  // Action: Send Invoice
  Future<bool> sendInvoice(String invoiceId, String scheduleId) async {
    try {
      actioningScheduleId.value = scheduleId;
      currentAction.value = 'Sending invoice...';

      await coachDashboardApiClient.sendInvoice(invoiceId);
      await fetchSchedules();
      fetchStats();

      ShowCustomToast().showSuccessToast(
        description: 'Invoice sent successfully',
      );
      return true;
    } catch (e) {
      _log.severe('Error sending invoice: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to send invoice');
      return false;
    } finally {
      actioningScheduleId.value = null;
      currentAction.value = '';
    }
  }

  // Action: Mark Invoice as Paid
  Future<bool> markInvoiceAsPaid(String invoiceId, String scheduleId) async {
    try {
      actioningScheduleId.value = scheduleId;
      currentAction.value = 'Marking as paid...';

      await coachDashboardApiClient.markAsPaid(invoiceId);
      await fetchSchedules();
      fetchStats();
      ShowCustomToast().showSuccessToast(description: 'Invoice marked as paid');
      return true;
    } catch (e) {
      _log.severe('Error marking invoice as paid: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to mark as paid');
      return false;
    } finally {
      actioningScheduleId.value = null;
      currentAction.value = '';
    }
  }

  // Action: Delete Single Schedule
  Future<bool> deleteSchedule(String scheduleId) async {
    try {
      actioningScheduleId.value = scheduleId;
      currentAction.value = 'Deleting schedule...';

      await coachDashboardApiClient.deleteSchedule(scheduleId);
      await fetchSchedules();
      fetchStats();
      ShowCustomToast().showSuccessToast(
        description: 'Schedule deleted successfully',
      );
      return true;
    } catch (e) {
      _log.severe('Error deleting schedule: $e');
      ShowCustomToast().showErrorToast(
        description: 'Failed to delete schedule',
      );
      return false;
    } finally {
      actioningScheduleId.value = null;
      currentAction.value = '';
    }
  }

  // Action: Delete Multiple Schedules
  Future<bool> deleteSelectedSchedules() async {
    if (selectedScheduleIds.isEmpty) return false;

    try {
      actioningScheduleId.value = 'batch-delete';
      currentAction.value = 'Deleting schedules...';

      for (final scheduleId in selectedScheduleIds) {
        await coachDashboardApiClient.deleteSchedule(scheduleId);
      }

      await fetchSchedules();
      clearSelection();
      fetchStats();
      ShowCustomToast().showSuccessToast(
        description: 'Schedules deleted successfully',
      );
      return true;
    } catch (e) {
      _log.severe('Error deleting schedules: $e');
      ShowCustomToast().showErrorToast(
        description: 'Failed to delete schedules',
      );
      return false;
    } finally {
      actioningScheduleId.value = null;
      currentAction.value = '';
    }
  }

  // Action: Add Freetime
  Future<bool> addFreetime(DateTime dateTime) async {
    try {
      isPerformingAction.value = true;
      final freetimeKey = 'freetime-${dateTime.toString()}';
      actioningScheduleId.value = freetimeKey;
      currentAction.value = 'Adding free time...';

      await coachDashboardApiClient.createFreetime(dateTime);
      await fetchFreeTimes();

      ShowCustomToast().showSuccessToast(description: 'Free time added');
      return true;
    } catch (e) {
      _log.severe('Error adding free time: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to add free time');
      return false;
    } finally {
      actioningScheduleId.value = null;
      currentAction.value = '';
      isPerformingAction.value = false;
    }
  }

  // Action: Remove Freetime
  Future<bool> removeFreetime(String freetimeId) async {
    try {
      isPerformingAction.value = true;
      actioningScheduleId.value = freetimeId;
      currentAction.value = 'Removing free time...';

      await coachDashboardApiClient.deleteFreetime(freetimeId);
      await fetchFreeTimes();

      ShowCustomToast().showSuccessToast(description: 'Free time removed');
      return true;
    } catch (e) {
      _log.severe('Error removing free time: $e');
      ShowCustomToast().showErrorToast(
        description: 'Failed to remove free time',
      );
      return false;
    } finally {
      actioningScheduleId.value = null;
      isPerformingAction.value = false;
      currentAction.value = '';
    }
  }

  // Refresh all data
  Future<void> refreshAll() async {
    await _loadAllData();
  }

  // Helper methods
  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  Student? getStudentById(String studentId) {
    return students.firstWhereOrNull((s) => s.id == studentId);
  }

  String getStudentName(String studentId) {
    final student = getStudentById(studentId);
    if (student == null) return 'Unknown Student';
    return '${student.firstName} ${student.lastName}';
  }

  Color getStudentColor(String studentId) {
    final student = getStudentById(studentId);
    if (student?.trainingColor == null) {
      return CrologioTheme.primaryColor;
    }
    return Color(int.parse(student!.trainingColor!.replaceFirst('#', '0xFF')));
  }

  // Menu actions
  void openProfileMenu(Offset tapPosition) {
    showMenu<String>(
      context: Get.context!,
      position: RelativeRect.fromLTRB(tapPosition.dx, tapPosition.dy, 16, 0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r12),
      ),
      items: <PopupMenuEntry<String>>[
        _menuItem(
          icon: Icons.notifications,
          text: 'Notifications',
          badge: notificationCount.value,
          value: 'notifications',
        ),
        _menuItem(
          icon: Icons.mail,
          text: 'Messages',
          badge: 0,
          value: 'messages',
        ),
        const PopupMenuDivider(),
        _menuItem(icon: Icons.person, text: 'Profile', value: 'profile'),
        _menuItem(
          icon: Icons.receipt_long,
          text: 'Invoices',
          value: 'invoices',
        ),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, color: CrologioTheme.errorColor),
              SizedBox(width: Insets.i12),
              Text('Logout', style: TextStyle(color: CrologioTheme.errorColor)),
            ],
          ),
        ),
      ],
    ).then(_handleMenuAction);
  }

  PopupMenuItem<String> _menuItem({
    required IconData icon,
    required String text,
    required String value,
    int? badge,
  }) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(icon, color: CrologioTheme.onSurfaceColor),
              if (badge != null && badge > 0)
                Positioned(
                  right: -6,
                  top: -6,
                  child: Container(
                    padding: EdgeInsets.all(Insets.i4),
                    decoration: BoxDecoration(
                      color: CrologioTheme.errorColor,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      badge.toString(),
                      style: CrologioTheme.labelSmall.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: Insets.i12),
          Text(text),
        ],
      ),
    );
  }

  void _handleMenuAction(dynamic value) {
    switch (value) {
      case 'notifications':
        break;
      case 'messages':
        break;
      case 'profile':
        break;
      case 'invoices':
        break;
      case 'logout':
        _logout();
        break;
    }
  }

  void _logout() async {
    await authApiClient.logout();
  }
}
