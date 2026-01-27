import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:crologio/presentation/coach/coach_dashboard/widget/schedule_action_dialog.dart';
import '../../../../export.dart';
import 'schedule_card.dart';
import 'add_schedule_dialog.dart';
import 'empty_widgets.dart';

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
      constraints: BoxConstraints(maxHeight: Get.height * 0.85),
      decoration: BoxDecoration(
        color: CrologioTheme.surfaceColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r24),
        ),
      ),
      child: Column(
        children: [
          _buildHandle(),
          _buildHeader(context),
          const Divider(height: 1),
          _buildSelectionControls(),
          Expanded(child: _buildContent(context)),
          _buildActionButtons(context),
        ],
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
          Obx(() {
            if (controller.isSelectionMode.value) {
              return Container(
                decoration: BoxDecoration(
                  color: CrologioTheme.errorColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(Icons.close, color: CrologioTheme.errorColor),
                  onPressed: () => controller.clearSelection(),
                ),
              );
            }
            return Container(
              padding: EdgeInsets.all(Insets.i10),
              decoration: BoxDecoration(
                color: CrologioTheme.primaryContainerColor,
                borderRadius: BorderRadius.circular(AppRadius.r12),
              ),
              child: Icon(
                Icons.access_time,
                color: CrologioTheme.primaryColor,
                size: 24,
              ),
            );
          }),
          SizedBox(width: Insets.i16),
          Expanded(
            child: Obx(() {
              if (controller.isSelectionMode.value) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${controller.selectedScheduleIds.length} selected',
                      style: CrologioTheme.headlineSmall,
                    ),
                    Text(
                      'Tap to select/deselect',
                      style: CrologioTheme.bodySmall.copyWith(
                        color: CrologioTheme.onSurfaceVariantColor,
                      ),
                    ),
                  ],
                );
              }

              // Re-fetch schedules to get updated data
              final updatedSchedules = controller.getSchedulesForHour(
                date,
                hour,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${hour.toString().padLeft(2, '0')}:00',
                    style: CrologioTheme.headlineSmall,
                  ),
                  Text(
                    '${updatedSchedules.length} session${updatedSchedules.length != 1 ? 's' : ''}',
                    style: CrologioTheme.bodySmall.copyWith(
                      color: CrologioTheme.onSurfaceVariantColor,
                    ),
                  ),
                ],
              );
            }),
          ),
          Obx(() {
            final isBatchDeleting = controller.isScheduleActioning(
              'batch-delete',
            );

            if (controller.isSelectionMode.value) {
              return Container(
                decoration: BoxDecoration(
                  color: CrologioTheme.errorColor,
                  borderRadius: BorderRadius.circular(AppRadius.r12),
                ),
                child: isBatchDeleting
                    ? SizedBox(
                        width: 40,
                        height: 40,
                        child: Center(
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                CrologioTheme.onErrorColor,
                              ),
                            ),
                          ),
                        ),
                      )
                    : IconButton(
                        icon: const Icon(
                          Icons.delete_sweep,
                          color: Colors.white,
                        ),
                        onPressed: () => _deleteSelected(context),
                      ),
              );
            }
            return IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSelectionControls() {
    return Obx(() {
      final updatedSchedules = controller.getSchedulesForHour(date, hour);
      if (updatedSchedules.isEmpty || !controller.isSelectionMode.value) {
        return const SizedBox.shrink();
      }

      final allSelected = updatedSchedules.every(
        (s) => controller.selectedScheduleIds.contains(s.id),
      );

      return Container(
        padding: EdgeInsets.symmetric(
          horizontal: Insets.i20,
          vertical: Insets.i12,
        ),
        decoration: BoxDecoration(
          color: CrologioTheme.primaryContainerColor.withValues(alpha: 0.5),
          border: Border(
            bottom: BorderSide(color: CrologioTheme.outlineVariantColor),
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              value: allSelected,
              onChanged: (value) {
                if (value == true) {
                  controller.selectAllSchedules(
                    updatedSchedules.map((s) => s.id).toList(),
                  );
                } else {
                  controller.clearSelection();
                }
              },
              activeColor: CrologioTheme.primaryColor,
            ),
            SizedBox(width: Insets.i8),
            Text('Select All', style: CrologioTheme.titleMedium),
            const Spacer(),
            if (controller.selectedScheduleIds.isNotEmpty)
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Insets.i12,
                  vertical: Insets.i6,
                ),
                decoration: BoxDecoration(
                  color: CrologioTheme.primaryColor,
                  borderRadius: BorderRadius.circular(AppRadius.r20),
                ),
                child: Text(
                  '${controller.selectedScheduleIds.length} / ${updatedSchedules.length}',
                  style: CrologioTheme.labelSmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }

  Widget _buildContent(BuildContext context) {
    return Obx(() {
      final updatedSchedules = controller.getSchedulesForHour(date, hour);

      if (updatedSchedules.isEmpty) {
        return EmptyStateWidget(
          icon: Icons.event_busy,

          title: 'No Sessions Scheduled',
          description: 'Add a schedule or mark as free time',
        );
      }

      return ListView.separated(
        padding: EdgeInsets.all(Insets.i20),
        itemCount: updatedSchedules.length,
        separatorBuilder: (context, index) => SizedBox(height: Insets.i14),
        itemBuilder: (context, index) =>
            ScheduleCard(schedule: updatedSchedules[index]),
      );
    });
  }

  Widget _buildActionButtons(BuildContext context) {
    final isPastTime = DateTime(
      date.year,
      date.month,
      date.day,
      hour,
    ).isBefore(DateTime.now());

    return Obx(() {
      final updatedFreeTimes = controller.getFreetimesForHour(date, hour);
      final hasFreetime = updatedFreeTimes.isNotEmpty;

      return Container(
        padding: EdgeInsets.all(Insets.i20),
        child: Row(
          children: [
            Expanded(
              child: SecondaryButton(
                text: "Add Schedule",
                icon: Icons.add,
                onPressed: () {
                  Navigator.pop(context);
                  _showAddScheduleDialog(context);
                },
              ),
            ),

            // --- FREETIME ACTION ---
            if (!isPastTime || hasFreetime) ...[
              SizedBox(width: Insets.i12),
              Expanded(
                child: hasFreetime
                    ? SecondaryButton(
                        text: "Remove",
                        isLoading: controller.isPerformingAction.value,
                        icon: Icons.event_busy,
                        borderColor: CrologioTheme.errorColor,
                        onPressed: () => _removeFreetime(context),
                      )
                    : SecondaryButton(
                        text: "Freetime",
                        isLoading: controller.isPerformingAction.value,
                        icon: Icons.event_available,
                        borderColor: CrologioTheme.warningColor,
                        onPressed: isPastTime
                            ? null // block add in past
                            : () => _addFreetime(context),
                      ),
              ),
            ],
          ],
        ),
      );
    });
  }

  void _showAddScheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) =>
          AddScheduleDialog(initialDate: date, initialHour: hour),
    );
  }

  Future<void> _addFreetime(BuildContext context) async {
    final success = await controller.addFreetime(
      DateTime(date.year, date.month, date.day, hour).toUtc(),
    );
    if (success && context.mounted) {
      // Controller updates freeTimes automatically via Obx
      // No need to close, UI will update
    }
  }

  Future<void> _removeFreetime(BuildContext context) async {
    final confirmed = await ScheduleActionDialog.showDeleteConfirmation(
      context: context,
      title: 'Remove Free Time',
      message: 'Are you sure you want to remove this free time slot?',
    );

    if (confirmed == true) {
      for (final freetime in controller.getFreetimesForHour(date, hour)) {
        final success = await controller.removeFreetime(freetime.id);
        if (success && context.mounted) {
          // Controller updates freeTimes automatically via Obx
          // No need to close, UI will update
          break;
        }
      }
    }
  }

  Future<void> _deleteSelected(BuildContext context) async {
    final confirmed = await ScheduleActionDialog.showDeleteConfirmation(
      context: context,
      title: 'Delete Schedules',
      message:
          'Are you sure you want to delete ${controller.selectedScheduleIds.length} schedule${controller.selectedScheduleIds.length > 1 ? 's' : ''}?',
      count: controller.selectedScheduleIds.length,
    );

    if (confirmed == true) {
      final success = await controller.deleteSelectedSchedules();
      if (success && context.mounted) {
        Navigator.pop(context);
      }
    }
  }
}
