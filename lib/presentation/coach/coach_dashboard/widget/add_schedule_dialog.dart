// lib/presentation/coach_dashboard/widgets/add_schedule_dialog.dart

import 'package:crologio/presentation/coach/coach_dashboard/coach_dashboard_controller.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../apis/dashboard_api_client.dart';
import '../../../../export.dart';

class AddScheduleDialog extends GetView<CoachDashboardController> {
  final DateTime initialDate;
  final int? initialHour;

  const AddScheduleDialog({
    super.key,
    required this.initialDate,
    this.initialHour,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: _AddScheduleContent(
        initialDate: initialDate,
        initialHour: initialHour,
      ),
    );
  }
}

class _AddScheduleContent extends StatefulWidget {
  final DateTime initialDate;
  final int? initialHour;

  const _AddScheduleContent({required this.initialDate, this.initialHour});

  @override
  State<_AddScheduleContent> createState() => _AddScheduleContentState();
}

class _AddScheduleContentState extends State<_AddScheduleContent> {
  final controller = Get.find<CoachDashboardController>();

  String scheduleType = 'single'; // 'single' or 'recurring'
  DateTime? startDate;
  DateTime? endDate;
  int? selectedHour;
  List<String> selectedStudents = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    startDate = widget.initialDate;
    selectedHour = widget.initialHour;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
        maxWidth: 500,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const Icon(Icons.event_note, color: Color(0xFF0284C7)),
                const SizedBox(width: 12),
                const Text(
                  'Add New Schedule',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Content
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Schedule Type
                  const Text(
                    'Schedule Type',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildTypeOption(
                          'Single Schedule',
                          'single',
                          Icons.event,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildTypeOption(
                          'Recurring Schedule',
                          'recurring',
                          Icons.event_repeat,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Date Selection
                  if (scheduleType == 'single') ...[
                    _buildDateField(
                      'Date',
                      startDate,
                      (date) => setState(() => startDate = date),
                    ),
                  ] else ...[
                    _buildDateField(
                      'Start Date',
                      startDate,
                      (date) => setState(() => startDate = date),
                    ),
                    const SizedBox(height: 16),
                    _buildDateField(
                      'End Date',
                      endDate,
                      (date) => setState(() => endDate = date),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Time Selection
                  _buildTimeField(),

                  const SizedBox(height: 16),

                  // Student Selection
                  _buildStudentSelection(),
                ],
              ),
            ),
          ),

          // Actions
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isFormValid() ? _handleSubmit : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0284C7),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : Text(
                            scheduleType == 'single'
                                ? 'Add Schedule'
                                : 'Add Recurring Schedule',
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeOption(String label, String value, IconData icon) {
    final isSelected = scheduleType == value;
    return GestureDetector(
      onTap: () => setState(() => scheduleType = value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF0284C7).withOpacity(0.1)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF0284C7) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF0284C7) : Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? const Color(0xFF0284C7) : Colors.grey,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateField(
    String label,
    DateTime? date,
    Function(DateTime) onDateSelected,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: date ?? DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: const ColorScheme.light(
                      primary: Color(0xFF0284C7),
                    ),
                  ),
                  child: child!,
                );
              },
            );
            if (picked != null) {
              onDateSelected(picked);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 20,
                  color: Color(0xFF0284C7),
                ),
                const SizedBox(width: 12),
                Text(
                  date != null
                      ? DateFormat('EEEE, MMMM d, yyyy').format(date)
                      : 'Pick a date',
                  style: TextStyle(
                    fontSize: 14,
                    color: date != null ? Colors.black87 : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Time',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<int>(
          value: selectedHour,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.access_time, color: Color(0xFF0284C7)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF0284C7)),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          hint: const Text('Select time'),
          items: List.generate(24, (index) {
            return DropdownMenuItem(
              value: index,
              child: Text('${index.toString().padLeft(2, '0')}:00'),
            );
          }),
          onChanged: (value) {
            setState(() => selectedHour = value);
          },
        ),
      ],
    );
  }

  Widget _buildStudentSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Students',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Obx(() {
          final students = controller.students;

          if (students.isEmpty) {
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'No students available',
                style: TextStyle(color: Colors.grey),
              ),
            );
          }

          return Container(
            constraints: const BoxConstraints(maxHeight: 200),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: students.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final student = students[index];
                final isSelected = selectedStudents.contains(student.id);

                return CheckboxListTile(
                  value: isSelected,
                  onChanged: (value) {
                    setState(() {
                      if (value == true) {
                        selectedStudents.add(student.id);
                      } else {
                        selectedStudents.remove(student.id);
                      }
                    });
                  },
                  title: Text(
                    '${student.firstName} ${student.lastName}',
                    style: const TextStyle(fontSize: 14),
                  ),
                  secondary: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: student.trainingColor != null
                          ? Color(
                              int.parse(
                                student.trainingColor!.replaceFirst(
                                  '#',
                                  '0xFF',
                                ),
                              ),
                            )
                          : const Color(0xFF02C7A8),
                      shape: BoxShape.circle,
                    ),
                  ),
                  activeColor: const Color(0xFF0284C7),
                  controlAffinity: ListTileControlAffinity.leading,
                  dense: true,
                );
              },
            ),
          );
        }),
      ],
    );
  }

  bool _isFormValid() {
    if (selectedHour == null || selectedStudents.isEmpty || startDate == null) {
      return false;
    }
    if (scheduleType == 'recurring' && endDate == null) {
      return false;
    }
    return true;
  }

  Future<void> _handleSubmit() async {
    if (!_isFormValid()) return;

    setState(() => isLoading = true);

    try {
      final userId = getStorageService.getUserData()?.id;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final timezone = DateTime.now().timeZoneName;
      final dateTime = DateTime(
        startDate!.year,
        startDate!.month,
        startDate!.day,
        selectedHour!,
      );

      await ScheduleApiClient().addSchedule(
        coachId: userId,
        studentIds: selectedStudents,
        date: dateTime,
        timezone: timezone,
      );

      await controller.fetchSchedules();

      if (mounted) {
        Navigator.pop(context);
        ShowCustomToast().showSuccessToast(
          description: 'Schedule added successfully',
        );
      }
    } catch (e) {
      ShowCustomToast().showErrorToast(
        description: 'Failed to add schedule: ${e.toString()}',
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }
}

// lib/presentation/coach_dashboard/widgets/statistics_section.dart

class StatisticsSection extends GetView<CoachDashboardController> {
  const StatisticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final stats = controller.stats.value;
      final isLoading = controller.isLoadingStats.value;

      if (isLoading) {
        return _buildShimmer();
      }

      if (stats == null) {
        return _buildError();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // This Week's Statistics
          const Text(
            "This Week's Statistics",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _buildStatCard(
                'Monthly Income',
                '€${stats.monthlyIncome.toStringAsFixed(2)}',
                const Color(0xFF223A5E),
                Icons.euro,
              ),
              _buildStatCard(
                'Weekly Income',
                '€${stats.weeklyPrice.toStringAsFixed(2)}',
                const Color(0xFF3A1536),
                Icons.euro,
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Invoice Status
          const Text(
            'Invoice Status',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _buildStatCard(
                'Paid Invoices',
                stats.totalPaid.toInt().toString(),
                const Color(0xFF223A5E),
                Icons.check_circle,
              ),
              _buildStatCard(
                'Unpaid Invoices',
                stats.totalUnpaid.toInt().toString(),
                const Color(0xFF3A1536),
                Icons.warning_amber,
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildStatCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white.withOpacity(0.8), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.white, size: 24),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: 200,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: List.generate(
            4,
            (index) => Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildError() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Column(
        children: [
          Icon(Icons.error_outline, color: Colors.red.shade700, size: 48),
          const SizedBox(height: 16),
          const Text(
            'Failed to load statistics',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text('Please try again', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => controller.fetchStats(),
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
