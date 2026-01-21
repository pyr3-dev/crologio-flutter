// lib/presentation/coach_dashboard/widgets/hour_details_sheet.dart

import 'package:crologio/models/dashboard/schedule_response.dart'
    show ScheduleResponse, FreetimeSlot, Invoice;

import '../../../../apis/dashboard_api_client.dart';
import '../../../../export.dart';
import 'add_schedule_dialog.dart';

class HourDetailsSheet extends GetView<CoachDashboardController> {
  final int hour;
  final DateTime date;
  final List<ScheduleResponse> schedules;
  final List<FreetimeSlot> freeTimes;

  const HourDetailsSheet({
    super.key,
    required this.hour,
    required this.date,
    required this.schedules,
    required this.freeTimes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0284C7).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.access_time,
                    color: Color(0xFF0284C7),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${hour.toString().padLeft(2, '0')}:00',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${schedules.length} session${schedules.length != 1 ? 's' : ''} scheduled',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          const Divider(),

          // Content
          Flexible(
            child: schedules.isEmpty
                ? _buildEmptyState(context)
                : _buildSchedulesList(context),
          ),

          // Actions
          if (schedules.isEmpty)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _showAddScheduleDialog(context);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add Schedule'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0284C7),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  if (freeTimes.isEmpty)
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _addFreetime(context),
                        icon: const Icon(Icons.event_available),
                        label: const Text('Add Freetime'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow.shade700,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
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

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event_busy, size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            const Text(
              'No sessions scheduled',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              'Add a schedule or mark as free time',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSchedulesList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      shrinkWrap: true,
      itemCount: schedules.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final schedule = schedules[index];
        return _buildScheduleItem(context, schedule);
      },
    );
  }

  Widget _buildScheduleItem(BuildContext context, ScheduleResponse schedule) {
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
                Text(
                  'Student',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
                if (schedule.invoice != null) ...[
                  const SizedBox(height: 8),
                  _buildInvoiceStatus(schedule.invoice!),
                ],
              ],
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) =>
                _handleScheduleAction(context, schedule, value),
            itemBuilder: (context) => [
              if (schedule.invoice == null)
                const PopupMenuItem(
                  value: 'create_invoice',
                  child: Row(
                    children: [
                      Icon(Icons.receipt, size: 20),
                      SizedBox(width: 12),
                      Text('Create Invoice'),
                    ],
                  ),
                ),
              if (schedule.invoice != null &&
                  schedule.invoice!.status != 'paid')
                const PopupMenuItem(
                  value: 'send_invoice',
                  child: Row(
                    children: [
                      Icon(Icons.email, size: 20),
                      SizedBox(width: 12),
                      Text('Send Invoice'),
                    ],
                  ),
                ),
              if (schedule.invoice != null &&
                  schedule.invoice!.status != 'paid')
                const PopupMenuItem(
                  value: 'mark_paid',
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, size: 20),
                      SizedBox(width: 12),
                      Text('Mark as Paid'),
                    ],
                  ),
                ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, size: 20, color: Colors.red),
                    SizedBox(width: 12),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceStatus(Invoice invoice) {
    Color statusColor;
    String statusText;

    switch (invoice.status) {
      case 'paid':
        statusColor = Colors.green;
        statusText = 'Paid';
        break;
      case 'email_sent':
        statusColor = Colors.blue;
        statusText = 'Email Sent';
        break;
      default:
        statusColor = Colors.red;
        statusText = 'Unpaid';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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

  void _handleScheduleAction(
    BuildContext context,
    ScheduleResponse schedule,
    String action,
  ) async {
    final invoiceApi = InvoiceApiClient();

    switch (action) {
      case 'create_invoice':
        try {
          ShowCustomToast().showSuccessToast(
            description: 'Creating invoice...',
          );
          await invoiceApi.createInvoiceForSchedule(schedule.id);
          await controller.fetchSchedules();
          ShowCustomToast().showSuccessToast(
            description: 'Invoice created successfully',
          );
        } catch (e) {
          ShowCustomToast().showErrorToast(
            description: 'Failed to create invoice',
          );
        }
        break;

      case 'send_invoice':
        if (schedule.invoice != null) {
          try {
            ShowCustomToast().showSuccessToast(
              description: 'Sending invoice...',
            );
            await invoiceApi.sendInvoice(schedule.invoice!.id);
            await controller.fetchSchedules();
            ShowCustomToast().showSuccessToast(
              description: 'Invoice sent successfully',
            );
          } catch (e) {
            ShowCustomToast().showErrorToast(
              description: 'Failed to send invoice',
            );
          }
        }
        break;

      case 'mark_paid':
        if (schedule.invoice != null) {
          try {
            ShowCustomToast().showSuccessToast(
              description: 'Marking as paid...',
            );
            await invoiceApi.markAsPaid(schedule.invoice!.id);
            await controller.fetchSchedules();
            ShowCustomToast().showSuccessToast(
              description: 'Invoice marked as paid',
            );
          } catch (e) {
            ShowCustomToast().showErrorToast(
              description: 'Failed to mark as paid',
            );
          }
        }
        break;

      case 'delete':
        _showDeleteConfirmation(context, schedule);
        break;
    }
  }

  void _showDeleteConfirmation(
    BuildContext context,
    ScheduleResponse schedule,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Schedule'),
        content: const Text(
          'Are you sure you want to delete this schedule? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                ShowCustomToast().showErrorToast(
                  description: 'Deleting schedule...',
                );
                await ScheduleApiClient().deleteSchedule(schedule.id);
                await controller.fetchSchedules();
                Navigator.pop(context); // Close bottom sheet
                ShowCustomToast().showSuccessToast(
                  description: 'Schedule deleted successfully',
                );
              } catch (e) {
                ShowCustomToast().showErrorToast(
                  description: 'Failed to delete schedule',
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _addFreetime(BuildContext context) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Adding free time...');
      final dateTime = DateTime(date.year, date.month, date.day, hour);
      await FreetimeApiClient().createFreetime(dateTime);
      await controller.fetchSchedules();
      Navigator.pop(context);
      ShowCustomToast().showSuccessToast(
        description: 'Free time added successfully',
      );
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to add free time');
    }
  }

  void _showAddScheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) =>
          AddScheduleDialog(initialDate: date, initialHour: hour),
    );
  }
}
