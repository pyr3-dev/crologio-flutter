import 'package:intl/intl.dart';
import 'package:crologio/export.dart';
import '../../../../models/dashboard/schedule_response.dart';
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
        : CrologioTheme.primaryColor;

    return Obx(() {
      final isSelectionMode = controller.isSelectionMode.value;
      final isSelected = controller.selectedScheduleIds.contains(schedule.id);
      final isActioning = controller.isScheduleActioning(schedule.id);

      return InkWell(
        onTap: isSelectionMode
            ? () => controller.toggleScheduleSelection(schedule.id)
            : onTap,
        borderRadius: BorderRadius.circular(AppRadius.r16),
        child: Container(
          padding: EdgeInsets.all(Insets.i16),
          decoration: BoxDecoration(
            color: isSelected && isSelectionMode
                ? color.withValues(alpha: 0.1)
                : CrologioTheme.surfaceColor,
            borderRadius: BorderRadius.circular(AppRadius.r16),
            border: Border.all(
              color: isSelected && isSelectionMode
                  ? color
                  : color.withValues(alpha: 0.3),
              width: isSelected && isSelectionMode ? 2.5 : 1.5,
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  if (isSelectionMode)
                    Padding(
                      padding: EdgeInsets.only(right: Insets.i14),
                      child: _buildCheckbox(isSelected),
                    ),
                  _buildAvatar(color, isActioning),
                  SizedBox(width: Insets.i14),
                  Expanded(
                    child: _buildInfo(studentName, context, isActioning),
                  ),
                  if (!isSelectionMode && showActions && !isActioning)
                    _buildMoreButton(context, color),
                  if (isActioning) _buildActionLoader(),
                ],
              ),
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
        color: isSelected ? CrologioTheme.primaryColor : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.r8),
        border: Border.all(
          color: isSelected
              ? CrologioTheme.primaryColor
              : CrologioTheme.outlineVariantColor,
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

  Widget _buildAvatar(Color color, bool isActioning) {
    return Opacity(
      opacity: isActioning ? 0.6 : 1.0,

      child: Container(
        padding: EdgeInsets.all(Insets.i12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppRadius.r12),
        ),
        child: const Icon(Icons.person, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildInfo(
    String studentName,
    BuildContext context,
    bool isActioning,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          studentName,
          style: CrologioTheme.titleMedium.copyWith(
            color: isActioning
                ? CrologioTheme.onSurfaceVariantColor
                : CrologioTheme.onSurfaceColor,
          ),
        ),
        SizedBox(height: Insets.i4),
        Row(
          children: [
            Icon(
              Icons.access_time,
              size: 14,
              color: CrologioTheme.onSurfaceVariantColor,
            ),
            SizedBox(width: Insets.i4),
            Text(
              DateFormat('HH:mm').format(schedule.scheduledAt.toLocal()),
              style: CrologioTheme.bodySmall.copyWith(
                color: CrologioTheme.onSurfaceVariantColor,
              ),
            ),
            if (schedule.invoice != null) ...[
              SizedBox(width: Insets.i12),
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
        statusColor = CrologioTheme.successColor;
        statusText = 'Paid';
        statusIcon = Icons.check_circle;
        break;
      case 'email_sent':
        statusColor = CrologioTheme.tertiaryColor;
        statusText = 'Sent';
        statusIcon = Icons.email;
        break;
      default:
        statusColor = CrologioTheme.warningColor;
        statusText = 'Unpaid';
        statusIcon = Icons.warning_amber;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: Insets.i8, vertical: Insets.i4),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.r8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon, size: 12, color: statusColor),
          SizedBox(width: Insets.i4),
          Text(
            statusText,
            style: CrologioTheme.labelSmall.copyWith(
              color: statusColor,
              fontWeight: FontWeight.bold,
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
        backgroundColor: color.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r10),
        ),
      ),
    );
  }

  Widget _buildActionLoader() {
    return SizedBox(width: 24, height: 24, child: CircularAnimationIndicator());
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
          color: CrologioTheme.successColor,
          onTap: () => _markAsPaid(context),
        ),
      ]);
    }

    actions.add(
      ActionItem(
        label: 'Delete Schedule',
        icon: Icons.delete,
        color: CrologioTheme.errorColor,
        onTap: () => _deleteSchedule(context),
      ),
    );

    ScheduleActionDialog.showActions(context: context, actions: actions);
  }

  Future<void> _createInvoice(BuildContext context) async {
    final success = await controller.createInvoiceForSchedule(schedule.id);
    if (success && context.mounted) {
      Get.back();
    }
  }

  Future<void> _sendInvoice(BuildContext context) async {
    final success = await controller.sendInvoice(
      schedule.invoice!.id,
      schedule.id,
    );
    if (success && context.mounted) {
      Get.back();
    }
  }

  Future<void> _markAsPaid(BuildContext context) async {
    final success = await controller.markInvoiceAsPaid(
      schedule.invoice!.id,
      schedule.id,
    );
    if (success && context.mounted) {
      Get.back();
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
      final success = await controller.deleteSchedule(schedule.id);
      if (success && context.mounted) {
        Get.back();
      }
    }
  }
}
