// lib/presentation/coach_dashboard/widgets/todays_sessions_sheet.dart
import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:intl/intl.dart';

import '../../../../apis/dashboard_api_client.dart';
import '../../../../export.dart';

class TodaysSessionsSheet extends GetView<CoachDashboardController> {
  const TodaysSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height * 0.8),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(Icons.calendar_today, color: Color(0xFF0284C7)),
                const SizedBox(width: 12),
                const Text(
                  "Today's Sessions",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
          ),

          const Divider(),

          // Date info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    DateFormat('EEEE, MMMM d, yyyy').format(DateTime.now()),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Obx(() {
                  final count = controller.todaySessionsCount;
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$count ${count == 1 ? 'session' : 'sessions'}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          // Sessions list
          Expanded(
            child: Obx(() {
              final today = DateTime.now();
              final todaySchedules = controller.getSchedulesForDate(today);

              if (todaySchedules.isEmpty) {
                return _buildEmptyState();
              }

              // Group by hour
              final groupedSchedules = _groupSchedulesByHour(todaySchedules);

              return ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: groupedSchedules.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final entry = groupedSchedules.entries.elementAt(index);
                  final hour = entry.key;
                  final schedules = entry.value;

                  return _buildHourGroup(hour, schedules);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Map<int, List<ScheduleResponse>> _groupSchedulesByHour(
    List<ScheduleResponse> schedules,
  ) {
    final Map<int, List<ScheduleResponse>> grouped = {};

    for (final schedule in schedules) {
      final hour = schedule.scheduledAt.hour;
      if (!grouped.containsKey(hour)) {
        grouped[hour] = [];
      }
      grouped[hour]!.add(schedule);
    }

    // Sort by hour
    final sortedKeys = grouped.keys.toList()..sort();
    final sortedMap = <int, List<ScheduleResponse>>{};
    for (final key in sortedKeys) {
      sortedMap[key] = grouped[key]!;
    }

    return sortedMap;
  }

  Widget _buildHourGroup(int hour, List<ScheduleResponse> schedules) {
    final uniqueStudents = <String>{};
    for (final schedule in schedules) {
      if (schedule.studentId != null) {
        uniqueStudents.add(schedule.studentId!);
      }
    }

    final firstSchedule = schedules.first;
    Color groupColor = const Color(0xFF02C7A8);

    if (schedules.length == 1 && firstSchedule.studentId != null) {
      groupColor = controller.getStudentColor(firstSchedule.studentId!);
    }

    return Container(
      decoration: BoxDecoration(
        color: groupColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: groupColor.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          // Group header
          InkWell(
            onTap: schedules.length > 1
                ? () => _showGroupDetails(hour, schedules)
                : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: groupColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.access_time,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '${hour.toString().padLeft(2, '0')}:00',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (schedules.length > 1) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: groupColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '${uniqueStudents.length} students',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (schedules.length == 1)
                          Text(
                            firstSchedule.studentId != null
                                ? controller.getStudentName(
                                    firstSchedule.studentId!,
                                  )
                                : 'Group Session',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (schedules.length > 1)
                    Icon(Icons.chevron_right, color: groupColor),
                  if (schedules.length == 1 && firstSchedule.invoice != null)
                    _buildInvoiceBadge(firstSchedule.invoice!),
                ],
              ),
            ),
          ),

          // Single schedule actions
          if (schedules.length == 1)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
                  const Spacer(),
                  if (firstSchedule.invoice == null)
                    OutlinedButton(
                      onPressed: () => _createInvoice(firstSchedule),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: groupColor,
                        side: BorderSide(color: groupColor),
                      ),
                      child: const Text('Create Invoice'),
                    ),
                  if (firstSchedule.invoice != null &&
                      firstSchedule.invoice!.status != 'paid') ...[
                    OutlinedButton.icon(
                      onPressed: () => _sendInvoice(firstSchedule.invoice!),
                      icon: const Icon(Icons.email, size: 16),
                      label: const Text('Send'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: groupColor,
                        side: BorderSide(color: groupColor),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () => _markAsPaid(firstSchedule.invoice!),
                      icon: const Icon(Icons.check_circle, size: 16),
                      label: const Text('Mark Paid'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.green,
                        side: const BorderSide(color: Colors.green),
                      ),
                    ),
                  ],
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () => _deleteSchedule(firstSchedule),
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInvoiceBadge(Invoice invoice) {
    Color statusColor;
    String statusText;

    switch (invoice.status) {
      case 'paid':
        statusColor = Colors.green;
        statusText = 'Paid';
        break;
      case 'email_sent':
        statusColor = Colors.blue;
        statusText = 'Sent';
        break;
      default:
        statusColor = Colors.red;
        statusText = 'Unpaid';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Text(
        statusText,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: statusColor,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event_busy, size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            const Text(
              'No Sessions Today',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              'There are no sessions scheduled for today',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showGroupDetails(int hour, List<ScheduleResponse> schedules) {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.7),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Icon(Icons.group, color: Color(0xFF0284C7)),
                  const SizedBox(width: 12),
                  Text(
                    '${hour.toString().padLeft(2, '0')}:00 Sessions',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: schedules.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final schedule = schedules[index];
                  return _buildScheduleDetailItem(schedule);
                },
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildScheduleDetailItem(ScheduleResponse schedule) {
    final studentName = schedule.studentId != null
        ? controller.getStudentName(schedule.studentId!)
        : 'Group Session';
    final color = schedule.studentId != null
        ? controller.getStudentColor(schedule.studentId!)
        : const Color(0xFF02C7A8);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      studentName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Student',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              if (schedule.invoice != null)
                _buildInvoiceBadge(schedule.invoice!),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Spacer(),
              if (schedule.invoice == null)
                OutlinedButton(
                  onPressed: () => _createInvoice(schedule),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: color,
                    side: BorderSide(color: color),
                  ),
                  child: const Text('Create Invoice'),
                ),
              if (schedule.invoice != null &&
                  schedule.invoice!.status != 'paid') ...[
                OutlinedButton.icon(
                  onPressed: () => _sendInvoice(schedule.invoice!),
                  icon: const Icon(Icons.email, size: 16),
                  label: const Text('Send'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: color,
                    side: BorderSide(color: color),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () => _markAsPaid(schedule.invoice!),
                  icon: const Icon(Icons.check_circle, size: 16),
                  label: const Text('Mark Paid'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.green,
                    side: const BorderSide(color: Colors.green),
                  ),
                ),
              ],
              const SizedBox(width: 8),
              IconButton(
                onPressed: () => _deleteSchedule(schedule),
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _createInvoice(ScheduleResponse schedule) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Creating invoice...');
      await InvoiceApiClient().createInvoiceForSchedule(schedule.id);
      await controller.fetchSchedules();
      ShowCustomToast().showSuccessToast(
        description: 'Invoice created successfully',
      );
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to create invoice');
    }
  }

  Future<void> _sendInvoice(Invoice invoice) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Sending invoice...');
      await InvoiceApiClient().sendInvoice(invoice.id);
      await controller.fetchSchedules();
      ShowCustomToast().showSuccessToast(
        description: 'Invoice sent successfully',
      );
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to send invoice');
    }
  }

  Future<void> _markAsPaid(Invoice invoice) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Marking as paid...');
      await InvoiceApiClient().markAsPaid(invoice.id);
      await controller.fetchSchedules();
      ShowCustomToast().showSuccessToast(description: 'Invoice marked as paid');
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to mark as paid');
    }
  }

  Future<void> _deleteSchedule(ScheduleResponse schedule) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Delete Schedule'),
        content: const Text(
          'Are you sure you want to delete this schedule? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        ShowCustomToast().showSuccessToast(description: 'Deleting schedule...');
        await ScheduleApiClient().deleteSchedule(schedule.id);
        await controller.fetchSchedules();
        ShowCustomToast().showSuccessToast(
          description: 'Schedule deleted successfully',
        );
      } catch (e) {
        ShowCustomToast().showErrorToast(
          description: 'Failed to delete schedule',
        );
      }
    }
  }
}

// lib/presentation/coach_dashboard/widgets/upcoming_sessions_sheet.dart

class UpcomingSessionsSheet extends GetView<CoachDashboardController> {
  const UpcomingSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height * 0.8),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(Icons.upcoming, color: Color(0xFF0284C7)),
                const SizedBox(width: 12),
                const Text(
                  'Upcoming Sessions',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
          ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                const Text(
                  'This Week',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Obx(() {
                  final count = controller.weekSessionsCount;
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$count ${count == 1 ? 'session' : 'sessions'}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          Expanded(
            child: Obx(() {
              final now = DateTime.now();
              final weekStart = now.subtract(Duration(days: now.weekday - 1));
              final weekEnd = weekStart.add(const Duration(days: 6));

              final upcomingSchedules =
                  controller.schedules
                      .where(
                        (schedule) =>
                            schedule.scheduledAt.isAfter(now) &&
                            schedule.scheduledAt.isAfter(weekStart) &&
                            schedule.scheduledAt.isBefore(
                              weekEnd.add(const Duration(days: 1)),
                            ),
                      )
                      .toList()
                    ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

              if (upcomingSchedules.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.event_available,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'No Upcoming Sessions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No sessions scheduled for this week',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }

              // Group by date
              final groupedByDate = <String, List<ScheduleResponse>>{};
              for (final schedule in upcomingSchedules) {
                final dateKey = DateFormat(
                  'yyyy-MM-dd',
                ).format(schedule.scheduledAt);
                if (!groupedByDate.containsKey(dateKey)) {
                  groupedByDate[dateKey] = [];
                }
                groupedByDate[dateKey]!.add(schedule);
              }

              return ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: groupedByDate.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 24),
                itemBuilder: (context, index) {
                  final entry = groupedByDate.entries.elementAt(index);
                  final dateKey = entry.key;
                  final schedules = entry.value;
                  final date = DateTime.parse(dateKey);

                  return _buildDateGroup(date, schedules);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildDateGroup(DateTime date, List<ScheduleResponse> schedules) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF0284C7).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            DateFormat('EEEE, MMMM d').format(date),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF0284C7),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...schedules.map(
          (schedule) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildScheduleCard(schedule),
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleCard(ScheduleResponse schedule) {
    final studentName = schedule.studentId != null
        ? controller.getStudentName(schedule.studentId!)
        : 'Group Session';
    final color = schedule.studentId != null
        ? controller.getStudentColor(schedule.studentId!)
        : const Color(0xFF02C7A8);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.person, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  studentName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('HH:mm').format(schedule.scheduledAt),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (schedule.invoice != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: _getInvoiceColor(
                  schedule.invoice!.status,
                ).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _getInvoiceColor(
                    schedule.invoice!.status,
                  ).withOpacity(0.3),
                ),
              ),
              child: Text(
                _getInvoiceText(schedule.invoice!.status),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _getInvoiceColor(schedule.invoice!.status),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _getInvoiceColor(String status) {
    switch (status) {
      case 'paid':
        return Colors.green;
      case 'email_sent':
        return Colors.blue;
      default:
        return Colors.red;
    }
  }

  String _getInvoiceText(String status) {
    switch (status) {
      case 'paid':
        return 'Paid';
      case 'email_sent':
        return 'Sent';
      default:
        return 'Unpaid';
    }
  }
}

// lib/presentation/coach_dashboard/widgets/month_sessions_sheet.dart

class MonthSessionsSheet extends GetView<CoachDashboardController> {
  const MonthSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height * 0.8),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(Icons.calendar_month, color: Color(0xFF0284C7)),
                const SizedBox(width: 12),
                const Text(
                  'Monthly Sessions',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
          ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                Text(
                  DateFormat('MMMM yyyy').format(DateTime.now()),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Obx(() {
                  final count = controller.monthSessionsCount;
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$count ${count == 1 ? 'session' : 'sessions'}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              final now = DateTime.now();
              final monthSchedules =
                  controller.schedules
                      .where(
                        (schedule) =>
                            schedule.scheduledAt.month == now.month &&
                            schedule.scheduledAt.year == now.year,
                      )
                      .toList()
                    ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

              if (monthSchedules.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.event_busy,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'No Sessions This Month',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No sessions scheduled for this month',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }

              // Group by date
              final groupedByDate = <String, List<ScheduleResponse>>{};
              for (final schedule in monthSchedules) {
                final dateKey = DateFormat(
                  'yyyy-MM-dd',
                ).format(schedule.scheduledAt);
                if (!groupedByDate.containsKey(dateKey)) {
                  groupedByDate[dateKey] = [];
                }
                groupedByDate[dateKey]!.add(schedule);
              }

              return ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: groupedByDate.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 24),
                itemBuilder: (context, index) {
                  final entry = groupedByDate.entries.elementAt(index);
                  final dateKey = entry.key;
                  final schedules = entry.value;
                  final date = DateTime.parse(dateKey);

                  return _buildDateGroup(date, schedules);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildDateGroup(DateTime date, List<ScheduleResponse> schedules) {
    final isToday = controller.isSameDay(date, DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isToday
                ? const Color(0xFF02C7A8).withOpacity(0.1)
                : const Color(0xFF0284C7).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                DateFormat('EEEE, MMMM d').format(date),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isToday
                      ? const Color(0xFF02C7A8)
                      : const Color(0xFF0284C7),
                ),
              ),
              if (isToday) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF02C7A8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Today',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...schedules.map(
          (schedule) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildScheduleCard(schedule),
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleCard(ScheduleResponse schedule) {
    final studentName = schedule.studentId != null
        ? controller.getStudentName(schedule.studentId!)
        : 'Group Session';
    final color = schedule.studentId != null
        ? controller.getStudentColor(schedule.studentId!)
        : const Color(0xFF02C7A8);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.person, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  studentName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('HH:mm').format(schedule.scheduledAt),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (schedule.invoice != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: _getInvoiceColor(
                  schedule.invoice!.status,
                ).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _getInvoiceColor(
                    schedule.invoice!.status,
                  ).withOpacity(0.3),
                ),
              ),
              child: Text(
                _getInvoiceText(schedule.invoice!.status),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _getInvoiceColor(schedule.invoice!.status),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _getInvoiceColor(String status) {
    switch (status) {
      case 'paid':
        return Colors.green;
      case 'email_sent':
        return Colors.blue;
      default:
        return Colors.red;
    }
  }

  String _getInvoiceText(String status) {
    switch (status) {
      case 'paid':
        return 'Paid';
      case 'email_sent':
        return 'Sent';
      default:
        return 'Unpaid';
    }
  }
}
