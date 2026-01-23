// lib/presentation/coach_dashboard/coach_dashboard_controller.dart
import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:intl/intl.dart';

import '../../../apis/dashboard_api_client.dart';
import '../../../export.dart';

class CoachDashboardController extends GetxController {
  final _log = Logger('CoachDashboardController');

  // API Clients
  final scheduleApi = ScheduleApiClient();
  final studentApi = StudentApiClient();
  final invoiceApi = InvoiceApiClient();
  final freetimeApi = FreetimeApiClient();

  // Loading states
  final isLoadingSchedules = false.obs;
  final isLoadingStats = false.obs;
  final isLoadingStudents = false.obs;
  final isLoadingFreeTimes = false.obs;
  final errorMessage = ''.obs;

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
      // fetchVacations(),
      fetchStats(),
      fetchFreeTimes(),
    ]);
  }

  Future<void> fetchSchedules() async {
    try {
      isLoadingSchedules.value = true;
      errorMessage.value = '';

      schedules.value = await scheduleApi.getSchedules();

      _log.info('Fetched ${schedules.length} schedules');
    } catch (e) {
      _log.severe('Error fetching schedules: $e');
      errorMessage.value = 'Failed to load schedules';
      ShowCustomToast().showErrorToast(description: 'Failed to load schedules');
    } finally {
      isLoadingSchedules.value = false;
    }
  }
  Future<void> fetchFreeTimes() async {
    try {
      isLoadingFreeTimes.value = true;
      errorMessage.value = '';

      freeTimes.value = await freetimeApi.getFreetimesByMonth(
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
      isLoadingSchedules.value = false;
    }
  }

  Future<void> fetchStudents() async {
    try {
      isLoadingStudents.value = true;
      students.value = await studentApi.getStudents();

      _log.info('Fetched ${students.length} students');
    } catch (e) {
      _log.severe('Error fetching students: $e');
      ShowCustomToast().showErrorToast(description: 'Failed to load students');
    } finally {
      isLoadingStudents.value = false;
    }
  }

  Future<void> fetchVacations() async {
    try {
      vacations.value = await scheduleApi.getVacations();
      _log.info('Fetched ${vacations.length} vacations');
    } catch (e) {
      _log.severe('Error fetching vacations: $e');
    }
  }

  Future<void> fetchStats() async {
    try {
      isLoadingStats.value = true;
      final userId = getStorageService.getUserData()?.id;
      if (userId != null) {
        stats.value = await studentApi.getSummary(userId);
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

  // Helper method to count unique sessions (considering groups)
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

  // Add selected month state
  final selectedMonth = DateTime.now().obs;

  // Update this method to be dynamic
  int getMonthSessionsCount(DateTime month) {
    final monthSchedules = schedules.where((schedule) {
      return schedule.scheduledAt.month == month.month &&
          schedule.scheduledAt.year == month.year;
    }).toList();

    return getRealTotalHours(monthSchedules);
  }

  // Keep the existing getter for current month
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

  // Add selection state
  final selectedScheduleIds = <String>[].obs;
  final isSelectionMode = false.obs;

  // Add selection methods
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

  Future<void> deleteSelectedSchedules() async {
    if (selectedScheduleIds.isEmpty) return;

    try {
      ShowCustomToast().showSuccessToast(description: 'Deleting schedules...');

      for (final scheduleId in selectedScheduleIds) {
        await ScheduleApiClient().deleteSchedule(scheduleId);
      }

      await fetchSchedules();
      clearSelection();

      ShowCustomToast().showSuccessToast(
        description: 'Schedules deleted successfully',
      );
    } catch (e) {
      ShowCustomToast().showErrorToast(
        description: 'Failed to delete schedules',
      );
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
      return const Color(0xFF02C7A8);
    }
    return Color(int.parse(student!.trainingColor!.replaceFirst('#', '0xFF')));
  }

  // Menu actions
  void openProfileMenu(Offset tapPosition) {
    showMenu<String>(
      context: Get.context!,
      position: RelativeRect.fromLTRB(tapPosition.dx, tapPosition.dy, 16, 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
            children: const [
              Icon(Icons.logout, color: Colors.red),
              SizedBox(width: 12),
              Text('Logout', style: TextStyle(color: Colors.red)),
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
              Icon(icon, color: Colors.black),
              if (badge != null && badge > 0)
                Positioned(
                  right: -6,
                  top: -6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      badge.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Text(text),
        ],
      ),
    );
  }

  void _handleMenuAction(dynamic value) {
    switch (value) {
      case 'notifications':
        // Navigate to notifications
        break;
      case 'messages':
        // Navigate to messages
        break;
      case 'profile':
        // Navigate to profile
        break;
      case 'invoices':
        // Navigate to invoices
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
