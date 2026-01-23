import 'package:intl/intl.dart';

import '../../../../export.dart';
import '../apis/dashboard_api_client.dart';
import '../models/dashboard/schedule_response.dart';
import 'schedule_action_dialog.dart';

class ScheduleCard extends GetView<CoachDashboardController> {
  final ScheduleResponse schedule;
  final VoidCallback? onTap;
  final bool showActions;

  const ScheduleCard({
    super.key,
    required this.schedule,
    this.onTap,
    this.showActions = true,
  });

  @override
  Widget build(BuildContext context) {
    final studentName = schedule.studentId != null
        ? controller.getStudentName(schedule.studentId!)
        : 'Group Session';
    final color = schedule.studentId != null
        ? controller.getStudentColor(schedule.studentId!)
        : const Color(0xFF02C7A8);

    return Obx(() {
      final isSelectionMode = controller.isSelectionMode.value;
      final isSelected = controller.selectedScheduleIds.contains(schedule.id);

      return InkWell(
        onTap: isSelectionMode
            ? () => controller.toggleScheduleSelection(schedule.id)
            : onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color.withOpacity(0.08), color.withOpacity(0.03)],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected && isSelectionMode
                  ? const Color(0xFF0284C7)
                  : color.withOpacity(0.3),
              width: isSelected && isSelectionMode ? 2.5 : 1.5,
            ),
            boxShadow: isSelected && isSelectionMode
                ? [
                    BoxShadow(
                      color: const Color(0xFF0284C7).withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  if (isSelectionMode)
                    Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: _buildCheckbox(isSelected),
                    ),
                  _buildAvatar(color),
                  const SizedBox(width: 14),
                  Expanded(child: _buildInfo(studentName, context)),
                  if (!isSelectionMode && showActions)
                    _buildMoreButton(context, color),
                ],
              ),
              if (!isSelectionMode && showActions) ...[
                const SizedBox(height: 14),
                _buildActionButtons(context, color),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildCheckbox(bool isSelected) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF0284C7) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? const Color(0xFF0284C7) : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: Icon(
        Icons.check,
        size: 16,
        color: isSelected ? Colors.white : Colors.transparent,
      ),
    );
  }

  Widget _buildAvatar(Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Icon(Icons.person, color: Colors.white, size: 22),
    );
  }

  Widget _buildInfo(String studentName, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          studentName,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(Icons.access_time, size: 14, color: Colors.grey.shade600),
            const SizedBox(width: 4),
            Text(
              DateFormat('HH:mm').format(schedule.scheduledAt),
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            if (schedule.invoice != null) ...[
              const SizedBox(width: 12),
              _buildInvoiceBadge(),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildInvoiceBadge() {
    final invoice = schedule.invoice!;
    Color statusColor;
    String statusText;
    IconData statusIcon;

    switch (invoice.status) {
      case 'paid':
        statusColor = Colors.green;
        statusText = 'Paid';
        statusIcon = Icons.check_circle;
        break;
      case 'email_sent':
        statusColor = Colors.blue;
        statusText = 'Sent';
        statusIcon = Icons.email;
        break;
      default:
        statusColor = Colors.orange;
        statusText = 'Unpaid';
        statusIcon = Icons.warning_amber;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon, size: 12, color: statusColor),
          const SizedBox(width: 4),
          Text(
            statusText,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoreButton(BuildContext context, Color color) {
    return IconButton(
      icon: const Icon(Icons.more_vert, size: 20),
      onPressed: () => _showActionMenu(context, color),
      style: IconButton.styleFrom(
        backgroundColor: color.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showActionMenu(BuildContext context, Color color) {
    final actions = <ActionItem>[];

    if (schedule.invoice == null) {
      actions.add(
        ActionItem(
          label: 'Create Invoice',
          icon: Icons.receipt,
          color: color,
          onTap: () => _createInvoice(context),
        ),
      );
    }

    if (schedule.invoice != null && schedule.invoice!.status != 'paid') {
      actions.addAll([
        ActionItem(
          label: 'Send Invoice',
          icon: Icons.email,
          color: color,
          onTap: () => _sendInvoice(context),
        ),
        ActionItem(
          label: 'Mark as Paid',
          icon: Icons.check_circle,
          color: Colors.green,
          onTap: () => _markAsPaid(context),
        ),
      ]);
    }

    actions.add(
      ActionItem(
        label: 'Delete Schedule',
        icon: Icons.delete,
        color: Colors.red,
        onTap: () => _deleteSchedule(context),
      ),
    );

    ScheduleActionDialog.showActions(context: context, actions: actions);
  }

  Widget _buildActionButtons(BuildContext context, Color color) {
    return Row(
      children: [
        const Spacer(),
        if (schedule.invoice == null)
          _actionButton(
            icon: Icons.receipt,
            label: 'Invoice',
            color: color,
            onTap: () => _createInvoice(context),
          ),
        if (schedule.invoice != null && schedule.invoice!.status != 'paid') ...[
          _actionButton(
            icon: Icons.email,
            label: 'Send',
            color: color,
            onTap: () => _sendInvoice(context),
          ),
          const SizedBox(width: 8),
          _actionButton(
            icon: Icons.check_circle,
            label: 'Paid',
            color: Colors.green,
            onTap: () => _markAsPaid(context),
          ),
        ],
        const SizedBox(width: 8),
        _actionIconButton(
          icon: Icons.delete,
          color: Colors.red,
          onTap: () => _deleteSchedule(context),
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _actionIconButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 20),
        onPressed: onTap,
        padding: const EdgeInsets.all(8),
        constraints: const BoxConstraints(),
      ),
    );
  }

  Future<void> _createInvoice(BuildContext context) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Creating invoice...');
      await InvoiceApiClient().createInvoiceForSchedule(schedule.id);
      await controller.fetchSchedules();
      ShowCustomToast().showSuccessToast(description: 'Invoice created');
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to create invoice');
    }
  }

  Future<void> _sendInvoice(BuildContext context) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Sending invoice...');
      await InvoiceApiClient().sendInvoice(schedule.invoice!.id);
      await controller.fetchSchedules();
      ShowCustomToast().showSuccessToast(description: 'Invoice sent');
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to send invoice');
    }
  }

  Future<void> _markAsPaid(BuildContext context) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Marking as paid...');
      await InvoiceApiClient().markAsPaid(schedule.invoice!.id);
      await controller.fetchSchedules();
      ShowCustomToast().showSuccessToast(description: 'Marked as paid');
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to mark as paid');
    }
  }

  Future<void> _deleteSchedule(BuildContext context) async {
    final confirmed = await ScheduleActionDialog.showDeleteConfirmation(
      context: context,
      title: 'Delete Schedule',
      message:
          'Are you sure you want to delete this schedule? This action cannot be undone.',
    );

    if (confirmed == true) {
      try {
        ShowCustomToast().showSuccessToast(description: 'Deleting...');
        await ScheduleApiClient().deleteSchedule(schedule.id);
        await controller.fetchSchedules();
        ShowCustomToast().showSuccessToast(description: 'Schedule deleted');
      } catch (e) {
        ShowCustomToast().showErrorToast(description: 'Failed to delete');
      }
    }
  }
}
