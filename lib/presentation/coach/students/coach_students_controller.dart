import 'package:crologio/export.dart';
import 'package:crologio/models/coach/coach_student_response.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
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

  // Search
  final RxBool isSearching = false.obs;
  final RxString searchQuery = ''.obs;
  final searchController = TextEditingController();

  // Data
  final RxList<CoachStudent> students = <CoachStudent>[].obs;
  final RxMap<String, StudentData> studentsDataMap =
      <String, StudentData>{}.obs;
  final RxList<CoachGroup> groups = <CoachGroup>[].obs;

  List<CoachStudent> get filteredStudents {
    if (searchQuery.value.isEmpty) {
      return students;
    }
    final query = searchQuery.value.toLowerCase();
    return students.where((student) {
      final fullName = student.fullName.toLowerCase();
      final email = student.email.toLowerCase();
      return fullName.contains(query) || email.contains(query);
    }).toList();
  }

  void toggleSearch() {
    isSearching.value = !isSearching.value;
    if (!isSearching.value) {
      searchQuery.value = '';
      searchController.clear();
    }
  }

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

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
    Get.toNamed(AppRoutes.qrCode);
    ShowCustomToast().showSuccessToast(
      description: 'Generated QR Code successfully!',
    );
  }

  void onEditStudent(CoachStudent student) {
    Get.bottomSheet(
      _EditStudentBottomSheet(student: student),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  final RxBool isDeletingStudent = false.obs;

  void onDeleteStudent(CoachStudent student) {
    final context = Get.context;
    if (context == null) return;

    ResponsivePopup.showCustomDialog(
      context: context,
      barrierDismissible: false,
      child: Obx(
        () => ConfirmationPopup(
          title: 'Delete ${student.fullName}?',
          message:
              'Are you sure you want to delete ${student.fullName} from the database?',
          confirmText: 'Delete',
          cancelText: 'Cancel',
          icon: Icons.delete_forever,
          isDestructive: true,
          isLoading: isDeletingStudent.value,
          onConfirm: () => _confirmDeleteStudent(student),
        ),
      ),
    );
  }

  Future<void> _confirmDeleteStudent(CoachStudent student) async {
    isDeletingStudent.value = true;

    try {
      await _apiClient.deleteStudent(student.id);
      students.remove(student);
      studentsDataMap.remove(student.id);

      Get.back(); // Close dialog
      ShowCustomToast().showSuccessToast(
        description: '${student.fullName} has been deleted',
      );
    } catch (e) {
      _log.severe('Error deleting student: $e');

      Get.back(); // Close dialog
      ShowCustomToast().showErrorToast(
        description: 'Failed to delete ${student.fullName}',
      );
    } finally {
      isDeletingStudent.value = false;
    }
  }

  void toggleGroups() {
    groupsExpanded.value = !groupsExpanded.value;
  }

  void toggleStudents() {
    studentsExpanded.value = !studentsExpanded.value;
  }

  final RxBool isUpdatingGroupColor = false.obs;

  void onChangeGroupColor(CoachGroup group) {
    final context = Get.context;
    if (context == null) return;

    Color pickerColor = group.groupColor;

    ResponsivePopup.showCustomDialog(
      context: context,
      child: StatefulBuilder(
        builder: (context, setState) {
          return Container(
            padding: EdgeInsets.all(Insets.i16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Choose Group Color',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                VSpace(Insets.i16),
                ColorPicker(
                  pickerColor: pickerColor,
                  onColorChanged: (color) {
                    setState(() => pickerColor = color);
                  },
                  enableAlpha: false,
                  displayThumbColor: true,
                  pickerAreaHeightPercent: 0.7,
                ),
                VSpace(Insets.i16),
                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: isUpdatingGroupColor.value
                              ? null
                              : () => Get.back(),
                          child: const Text('Cancel'),
                        ),
                      ),
                      HSpace(Insets.i16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: isUpdatingGroupColor.value
                              ? null
                              : () => _updateGroupColor(group, pickerColor),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: pickerColor,
                            foregroundColor:
                                pickerColor.computeLuminance() > 0.5
                                ? Colors.black
                                : Colors.white,
                          ),
                          child: isUpdatingGroupColor.value
                              ? SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: pickerColor.computeLuminance() > 0.5
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                )
                              : const Text('Save'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _updateGroupColor(CoachGroup group, Color newColor) async {
    isUpdatingGroupColor.value = true;

    try {
      final colorHex =
          '#${newColor.toARGB32().toRadixString(16).substring(2).toUpperCase()}';

      await _apiClient.updateGroupColor(groupId: group.id, newColor: colorHex);

      // Update the group in the list with new color
      final index = groups.indexWhere((g) => g.id == group.id);
      if (index != -1) {
        groups[index] = group.copyWith(color: colorHex);
      }

      Get.back();
      ShowCustomToast().showSuccessToast(
        description: 'Group color updated successfully',
      );
    } catch (e) {
      _log.severe('Error updating group color: $e');

      Get.back();
      ShowCustomToast().showErrorToast(
        description: 'Failed to update group color',
      );
    } finally {
      isUpdatingGroupColor.value = false;
    }
  }

  final RxBool isDeletingGroup = false.obs;

  void onDeleteGroup(CoachGroup group) {
    final context = Get.context;
    if (context == null) return;

    ResponsivePopup.showCustomDialog(
      context: context,
      barrierDismissible: false,
      child: Obx(
        () => ConfirmationPopup(
          title: 'Delete Group Sessions',
          message:
              'Are you sure you want to delete all upcoming sessions for this group? This action cannot be undone.',
          confirmText: 'Delete',
          cancelText: 'Cancel',
          icon: Icons.delete_forever,
          isDestructive: true,
          isLoading: isDeletingGroup.value,
          onConfirm: () => _confirmDeleteGroupSessions(group),
        ),
      ),
    );
  }

  Future<void> _confirmDeleteGroupSessions(CoachGroup group) async {
    isDeletingGroup.value = true;

    try {
      final scheduleIds = group.schedules.map((s) => s.id).toList();

      if (scheduleIds.isEmpty) {
        Get.back();
        ShowCustomToast().showErrorToast(
          description: 'No sessions to delete for this group',
        );
        return;
      }

      await _apiClient.deleteGroupSessions(scheduleIds);

      groups.remove(group);

      Get.back();
      ShowCustomToast().showSuccessToast(
        description: 'Group sessions have been deleted',
      );
    } catch (e) {
      _log.severe('Error deleting group sessions: $e');

      Get.back();
      ShowCustomToast().showErrorToast(
        description: 'Failed to delete group sessions',
      );
    } finally {
      isDeletingGroup.value = false;
    }
  }
}

class _EditStudentBottomSheet extends StatelessWidget {
  final CoachStudent student;

  const _EditStudentBottomSheet({required this.student});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.85),
        decoration: BoxDecoration(
          color: CrologioTheme.surfaceColor,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.r24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHandle(),
            _buildHeader(context),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(Insets.i20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildNameChip(),
                    VSpace(Insets.i20),
                    _buildFormFields(context),
                    VSpace(Insets.i24),
                    _buildNotifyButton(context),
                    VSpace(Insets.i16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHandle() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: Insets.i12),
      width: 50,
      height: 5,
      decoration: BoxDecoration(
        color: CrologioTheme.outlineVariantColor,
        borderRadius: BorderRadius.circular(AppRadius.r10),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Insets.i20,
        Insets.i8,
        Insets.i20,
        Insets.i16,
      ),
      child: Row(
        children: [
          Text(
            'Edit Student',
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Get.back(),
          ),
        ],
      ),
    );
  }

  Widget _buildNameChip() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Insets.i16,
        vertical: Insets.i8,
      ),
      margin: EdgeInsets.symmetric(vertical: Insets.i8),
      decoration: BoxDecoration(
        color: student.studentColor,
        borderRadius: BorderRadius.circular(AppRadius.r20),
      ),
      child: Text(
        student.fullName,
        style: TextStyle(
          color: student.studentColor.computeLuminance() > 0.5
              ? Colors.black
              : Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildFormFields(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          context: context,
          label: 'First Name',
          value: student.firstName,
          hint: 'Enter first name',
        ),
        VSpace(Insets.i16),
        _buildTextField(
          context: context,
          label: 'Last Name',
          value: student.lastName,
          hint: 'Enter last name',
        ),
        VSpace(Insets.i16),
        _buildTextField(
          context: context,
          label: 'Email',
          value: student.email,
          hint: 'Enter email',
        ),
        VSpace(Insets.i16),
        _buildTextField(
          context: context,
          label: 'Phone Number',
          value: student.phoneNumber ?? '',
          hint: 'Enter phone number',
        ),
        VSpace(Insets.i16),
        _buildTextField(
          context: context,
          label: 'Postal Code',
          value: student.postalCode ?? '',
          hint: 'Enter postal code',
        ),
        VSpace(Insets.i16),
        _buildTextField(
          context: context,
          label: 'House Number',
          value: student.houseNumber ?? '',
          hint: 'Enter house number',
        ),
        VSpace(Insets.i16),
        _buildTextField(
          context: context,
          label: 'City',
          value: student.city ?? '',
          hint: 'Enter city',
        ),
        VSpace(Insets.i16),
        _buildTextField(
          context: context,
          label: 'Street',
          value: student.street ?? '',
          hint: 'Enter street',
        ),
      ],
    );
  }

  Widget _buildTextField({
    required BuildContext context,
    required String label,
    required String value,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          hintText: hint,
          labelText: label,
          editingController: TextEditingController(text: value),
          readOnly: true,
          fillColor: Colors.grey.shade100,
        ),
      ],
    );
  }

  Widget _buildNotifyButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => _showNotifyDialog(context),
        icon: const Icon(Icons.notifications_outlined),
        label: const Text('Notify User To Change'),
        style: ElevatedButton.styleFrom(
          backgroundColor: CrologioTheme.primaryColor,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: Insets.i16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.r12),
          ),
        ),
      ),
    );
  }

  void _showNotifyDialog(BuildContext context) {
    final messageController = TextEditingController();
    final apiClient = CoachDashboardApiClient();

    ResponsivePopup.showCustomDialog(
      context: context,
      barrierDismissible: false,
      child: _NotifyDialogContent(
        student: student,
        messageController: messageController,
        apiClient: apiClient,
      ),
    );
  }
}

class _NotifyDialogContent extends StatefulWidget {
  final CoachStudent student;
  final TextEditingController messageController;
  final CoachDashboardApiClient apiClient;

  const _NotifyDialogContent({
    required this.student,
    required this.messageController,
    required this.apiClient,
  });

  @override
  State<_NotifyDialogContent> createState() => _NotifyDialogContentState();
}

class _NotifyDialogContentState extends State<_NotifyDialogContent> {
  bool _isLoading = false;

  Future<void> _sendNotification() async {
    setState(() => _isLoading = true);

    try {
      await widget.apiClient.createProfileChangeRequest(
        receiverId: widget.student.id,
        message: widget.messageController.text,
      );

      if (mounted) Navigator.pop(context);
      ShowCustomToast().showSuccessToast(
        description: 'Notification sent to ${widget.student.fullName}',
      );
    } catch (e) {
      if (mounted) Navigator.pop(context);
      ShowCustomToast().showErrorToast(
        description: 'Failed to send notification',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.i24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Notify User to Change Their Profile',
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          VSpace(Insets.i8),
          Text(
            'Send message about missing fields etc.',
            style: context.textTheme.bodyMedium?.copyWith(
              color: CrologioTheme.onSurfaceVariantColor,
            ),
          ),
          VSpace(Insets.i20),
          CustomTextField(
            hintText: 'Enter message (optional)',
            editingController: widget.messageController,
            maxLines: 4,
            minLines: 2,
            fillColor: Colors.grey.shade200,
            readOnly: _isLoading,
          ),
          VSpace(Insets.i24),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: _isLoading ? null : () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ),
              HSpace(Insets.i16),
              Expanded(
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _sendNotification,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CrologioTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: Insets.i14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r10),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Send'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
