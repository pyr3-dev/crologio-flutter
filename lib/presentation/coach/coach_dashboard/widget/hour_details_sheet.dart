import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:crologio/widgets/schedule_action_dialog.dart';
import '../../../../apis/dashboard_api_client.dart';
import '../../../../export.dart';
import '../../../../widgets/schedule_card.dart';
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
      constraints: BoxConstraints(maxHeight: Get.height * 0.85),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _buildHandle(),
          _buildHeader(context),
          const Divider(height: 1),
          _buildSelectionControls(),
          Expanded(
            child: schedules.isEmpty
                ? _buildEmptyState()
                : _buildSchedulesList(),
          ),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildHandle() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      width: 50,
      height: 5,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Row(
        children: [
          Obx(() {
            if (controller.isSelectionMode.value) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(Icons.close, color: Colors.red.shade700),
                  onPressed: () => controller.clearSelection(),
                ),
              );
            }
            return Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF0284C7).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.access_time,
                color: Color(0xFF0284C7),
                size: 24,
              ),
            );
          }),
          const SizedBox(width: 16),
          Expanded(
            child: Obx(() {
              if (controller.isSelectionMode.value) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${controller.selectedScheduleIds.length} selected',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Tap to select/deselect',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${hour.toString().padLeft(2, '0')}:00',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${schedules.length} session${schedules.length != 1 ? 's' : ''}',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              );
            }),
          ),
          Obx(() {
            if (controller.isSelectionMode.value) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.delete_sweep, color: Colors.white),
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
    if (schedules.isEmpty || !controller.isSelectionMode.value) {
      return const SizedBox.shrink();
    }

    final allSelected = schedules.every(
      (s) => controller.selectedScheduleIds.contains(s.id),
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF0284C7).withOpacity(0.05),
            const Color(0xFF02C7A8).withOpacity(0.05),
          ],
          ),
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Checkbox(
            value: allSelected,
            onChanged: (value) {
              if (value == true) {
                controller.selectAllSchedules(
                  schedules.map((s) => s.id).toList(),
                );
              } else {
                controller.clearSelection();
              }
            },
            activeColor: const Color(0xFF0284C7),
          ),
          const SizedBox(width: 8),
          const Text(
            'Select All',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          if (controller.selectedScheduleIds.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6,
                ),
              decoration: BoxDecoration(
                color: const Color(0xFF0284C7),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${controller.selectedScheduleIds.length} / ${schedules.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
    );
    
  }

  Widget _buildSchedulesList() {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: schedules.length,
      separatorBuilder: (context, index) => const SizedBox(height: 14),
      itemBuilder: (context, index) => ScheduleCard(schedule: schedules[index]),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.event_busy,
                size: 64,
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Sessions Scheduled',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'Add a schedule or mark as free time',
              style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final isPastTime = DateTime(
      date.year,
      date.month,
      date.day,
      hour,
    ).isBefore(DateTime.now());

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                _showAddScheduleDialog(context);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Schedule'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF0284C7),
                side: const BorderSide(color: Color(0xFF0284C7)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          if (!isPastTime) ...[
            const SizedBox(width: 12),
            Expanded(
              child: freeTimes.isEmpty
                  ? OutlinedButton.icon(
                      onPressed: () => _addFreetime(context),
                      icon: const Icon(Icons.event_available),
                      label: const Text('Freetime'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.yellow.shade700,
                        side: BorderSide(color: Colors.yellow.shade700),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    )
                  : OutlinedButton.icon(
                      onPressed: () => _removeFreetime(context),
                      icon: const Icon(Icons.event_busy),
                      label: const Text('Remove'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
            ),
          ],
        ],
      ),
    );
  }

  void _showAddScheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) =>
          AddScheduleDialog(initialDate: date, initialHour: hour),
    );
  }

  Future<void> _addFreetime(BuildContext context) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Adding free time...');
      final dateTime = DateTime(date.year, date.month, date.day, hour).toUtc();
      await FreetimeApiClient().createFreetime(dateTime);
      await controller.fetchFreeTimes();
      Navigator.pop(context);
      ShowCustomToast().showSuccessToast(description: 'Free time added');
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to add free time');
    }
  }

  Future<void> _removeFreetime(BuildContext context) async {
    final confirmed = await ScheduleActionDialog.showDeleteConfirmation(
      context: context,
      title: 'Remove Free Time',
      message: 'Are you sure you want to remove this free time slot?',
    );

    if (confirmed == true) {
      try {
        ShowCustomToast().showSuccessToast(description: 'Removing...');
        for (final freetime in freeTimes) {
          await FreetimeApiClient().deleteFreetime(freetime.id);
        }
        await controller.fetchFreeTimes();
        Navigator.pop(context);
        ShowCustomToast().showSuccessToast(description: 'Free time removed');
      } catch (e) {
        ShowCustomToast().showErrorToast(description: 'Failed to remove');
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
      await controller.deleteSelectedSchedules();
      Navigator.pop(context);
    }
  }
}
