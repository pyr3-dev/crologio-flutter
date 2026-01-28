import 'package:crologio/export.dart';
import 'package:crologio/models/coach/coach_student_response.dart';
import 'package:intl/intl.dart';

class CoachStudentsController extends GetxController {
  final _log = Logger('CoachStudentsController');
  final CoachDashboardApiClient _apiClient = CoachDashboardApiClient();

  final RxBool groupsExpanded = true.obs;
  final RxBool studentsExpanded = true.obs;

  // Loading and error states
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool hasError = false.obs;

  // Data
  final RxList<CoachStudent> students = <CoachStudent>[].obs;
  final RxMap<String, StudentData> studentsDataMap =
      <String, StudentData>{}.obs;
  final RxList<CoachGroup> groups = <CoachGroup>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    isLoading.value = true;
    hasError.value = false;
    errorMessage.value = '';

    try {
      // Fetch students and groups in parallel
      final results = await Future.wait([
        _apiClient.getCoachStudents(),
        _apiClient.getGroups(),
      ]);

      final fetchedStudents = results[0] as List<CoachStudent>;
      final fetchedGroups = results[1] as List<CoachGroup>;

      students.assignAll(fetchedStudents);
      groups.assignAll(fetchedGroups);

      // Fetch students data using their IDs
      if (fetchedStudents.isNotEmpty) {
        final studentIds = fetchedStudents.map((s) => s.id).toList();
        final fetchedStudentsData = await _apiClient.getStudentsData(
          studentIds,
        );

        // Create a map for quick lookup
        final dataMap = <String, StudentData>{};
        for (final data in fetchedStudentsData) {
          dataMap[data.studentId] = data;
        }
        studentsDataMap.assignAll(dataMap);
      }

      _log.info(
        'Fetched ${students.length} students and ${groups.length} groups',
      );
    } catch (e, stackTrace) {
      _log.severe('Error fetching data: $e', e, stackTrace);
      hasError.value = true;
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  StudentData? getStudentData(String studentId) {
    return studentsDataMap[studentId];
  }

  static const List<String> _daysOfWeek = [
    'Sun', // 0 - Sunday
    'Mon', // 1 - Monday
    'Tue', // 2 - Tuesday
    'Wed', // 3 - Wednesday
    'Thu', // 4 - Thursday
    'Fri', // 5 - Friday
    'Sat', // 6 - Saturday
  ];

  String formatClosestTrainingDate(DateTime? date) {
    if (date == null) return 'None';

    final localDate = date.toLocal();

    // Dart weekday: 1=Monday...7=Sunday
    final jsWeekday = localDate.weekday == 7 ? 0 : localDate.weekday;
    final dayName = _daysOfWeek[jsWeekday];
    final hour = localDate.hour;
    final nextHour = hour + 1;
    final formattedDate = DateFormat('d.M.yyyy').format(localDate);

    return '$dayName. $hour - $nextHour Uhr $formattedDate';
  }

  String formatTotalHours(int? hours) {
    if (hours == null || hours == 0) return '0 hours';
    return '$hours ${hours == 1 ? 'hour' : 'hours'}';
  }

  void onAddStudent() {
    Get.snackbar("Add", "Add student clicked");
  }

  void onEditStudent(CoachStudent student) {
    Get.snackbar("Edit", "Edit student: ${student.fullName}");
  }

  void onDeleteStudent(CoachStudent student) {
    Get.snackbar("Delete", "Delete student: ${student.fullName}");
  }

  void toggleGroups() {
    groupsExpanded.value = !groupsExpanded.value;
  }

  void toggleStudents() {
    studentsExpanded.value = !studentsExpanded.value;
  }

  void onEditGroup(CoachGroup group) {
    Get.snackbar("Edit", "Edit group: ${group.name}");
  }

  void onDeleteGroup(CoachGroup group) {
    Get.snackbar("Delete", "Delete group: ${group.name}");
  }
}
