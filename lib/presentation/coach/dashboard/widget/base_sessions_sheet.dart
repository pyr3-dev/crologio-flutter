import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:intl/intl.dart';
import 'package:crologio/export.dart';
import 'schedule_card.dart';
import 'empty_widgets.dart';

class BaseSessionsSheet extends GetView<CoachDashboardController> {
  final String title;
  final IconData icon;
  final List<ScheduleResponse> Function() getSchedules;
  final String emptyMessage;
  final String emptyDescription;

  const BaseSessionsSheet({
    super.key,
    required this.title,
    required this.icon,
    required this.getSchedules,
    required this.emptyMessage,
    required this.emptyDescription,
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
          _buildSessionCountInfo(),
          Expanded(child: _buildContent(context)),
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
                  tooltip: 'Cancel selection',
                ),
              );
            }
            return Container(
              padding: EdgeInsets.all(Insets.i10),
              decoration: BoxDecoration(
                color: CrologioTheme.primaryContainerColor,
                borderRadius: BorderRadius.circular(AppRadius.r12),
              ),
              child: Icon(icon, color: CrologioTheme.primaryColor, size: 24),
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
              return Text(title, style: CrologioTheme.headlineSmall);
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
                        tooltip: 'Delete selected',
                      ),
              );
            }
            return IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSelectionControls() {
    return Obx(() {
      final schedules = getSchedules();
      if (schedules.isEmpty) return const SizedBox.shrink();

      final allScheduleIds = schedules.map((s) => s.id).toList();

      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: controller.isSelectionMode.value ? null : 0,
        child: controller.isSelectionMode.value
            ? Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Insets.i20,
                  vertical: Insets.i12,
                ),
                decoration: BoxDecoration(
                  color: CrologioTheme.primaryContainerColor.withValues(
                    alpha: 0.5,
                  ),
                  border: Border(
                    bottom: BorderSide(
                      color: CrologioTheme.outlineVariantColor,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: allScheduleIds.every(
                        (id) => controller.selectedScheduleIds.contains(id),
                      ),
                      tristate:
                          controller.selectedScheduleIds.isNotEmpty &&
                          !allScheduleIds.every(
                            (id) => controller.selectedScheduleIds.contains(id),
                          ),
                      onChanged: (value) {
                        if (value == true) {
                          controller.selectAllSchedules(allScheduleIds);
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
                          '${controller.selectedScheduleIds.length} / ${allScheduleIds.length}',
                          style: CrologioTheme.labelSmall.copyWith(
                            color: CrologioTheme.onPrimaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              )
            : const SizedBox.shrink(),
      );
    });
  }

  Widget _buildSessionCountInfo() {
    return Obx(() {
      final schedules = getSchedules();
      if (schedules.isEmpty) return const SizedBox.shrink();

      final count = controller.getRealTotalHours(schedules);

      return Container(
        padding: EdgeInsets.symmetric(
          horizontal: Insets.i20,
          vertical: Insets.i16,
        ),
        decoration: BoxDecoration(
          color: CrologioTheme.surfaceVariantColor,
          border: Border(
            bottom: BorderSide(color: CrologioTheme.outlineVariantColor),
          ),
        ),
        child: Row(
          children: [
            if (!controller.isSelectionMode.value)
              Expanded(
                child: Text(
                  _getDateRangeText(),
                  style: CrologioTheme.titleMedium,
                ),
              ),
            if (!controller.isSelectionMode.value) const Spacer(),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Insets.i14,
                vertical: Insets.i8,
              ),
              decoration: BoxDecoration(
                color: CrologioTheme.primaryContainerColor,
                borderRadius: BorderRadius.circular(AppRadius.r20),
                border: Border.all(
                  color: CrologioTheme.primaryColor.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.event_note,
                    size: 16,
                    color: CrologioTheme.primaryColor,
                  ),
                  SizedBox(width: Insets.i6),
                  Text(
                    '$count ${count == 1 ? 'session' : 'sessions'}',
                    style: CrologioTheme.labelSmall.copyWith(
                      color: CrologioTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            if (!controller.isSelectionMode.value) ...[
              SizedBox(width: Insets.i12),
              Container(
                decoration: BoxDecoration(
                  color: CrologioTheme.primaryContainerColor,
                  borderRadius: BorderRadius.circular(AppRadius.r10),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.checklist,
                    size: 20,
                    color: CrologioTheme.primaryColor,
                  ),
                  onPressed: () => controller.toggleSelectionMode(),
                  tooltip: 'Select mode',
                  padding: EdgeInsets.all(Insets.i8),
                  constraints: const BoxConstraints(),
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  String _getDateRangeText() {
    if (title.contains('Today')) {
      return DateFormat('EEEE, MMMM d, yyyy').format(DateTime.now());
    } else if (title.contains('Upcoming')) {
      return 'This Week';
    } else {
      return DateFormat('MMMM yyyy').format(DateTime.now());
    }
  }

  Widget _buildContent(BuildContext context) {
    return Obx(() {
      final schedules = getSchedules();

      if (schedules.isEmpty) {
        return EmptyStateWidget(
          icon: Icons.event_busy,
          title: emptyMessage,
          description: emptyDescription,
        );
      }

      final groupedByDate = _groupSchedulesByDate(schedules);

      return ListView.separated(
        padding: EdgeInsets.all(Insets.i20),
        itemCount: groupedByDate.length,
        separatorBuilder: (context, index) => SizedBox(height: Insets.i24),
        itemBuilder: (context, index) {
          final entry = groupedByDate.entries.elementAt(index);
          final date = entry.key;
          final dateSchedules = entry.value;

          return _buildDateSection(context, date, dateSchedules);
        },
      );
    });
  }

  Map<DateTime, List<ScheduleResponse>> _groupSchedulesByDate(
    List<ScheduleResponse> schedules,
  ) {
    final Map<DateTime, List<ScheduleResponse>> grouped = {};

    for (final schedule in schedules) {
      final date = DateTime(
        schedule.scheduledAt.year,
        schedule.scheduledAt.month,
        schedule.scheduledAt.day,
      );

      if (!grouped.containsKey(date)) {
        grouped[date] = [];
      }
      grouped[date]!.add(schedule);
    }

    return Map.fromEntries(
      grouped.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );
  }

  Widget _buildDateSection(
    BuildContext context,
    DateTime date,
    List<ScheduleResponse> schedules,
  ) {
    final isToday = controller.isSameDay(date, DateTime.now());
    final groupedByHour = _groupSchedulesByHour(schedules);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: Insets.i16,
            vertical: Insets.i10,
          ),
          decoration: BoxDecoration(
            color: isToday
                ? CrologioTheme.primaryContainerColor
                : CrologioTheme.surfaceVariantColor,
            borderRadius: BorderRadius.circular(AppRadius.r12),
            border: Border.all(
              color: isToday
                  ? CrologioTheme.primaryColor.withValues(alpha: 0.3)
                  : CrologioTheme.outlineVariantColor,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.calendar_today,
                size: 16,
                color: isToday
                    ? CrologioTheme.primaryColor
                    : CrologioTheme.outlineColor,
              ),
              SizedBox(width: Insets.i8),
              Text(
                DateFormat('EEEE, MMMM d').format(date),
                style: CrologioTheme.labelLarge.copyWith(
                  color: isToday
                      ? CrologioTheme.primaryColor
                      : CrologioTheme.onSurfaceVariantColor,
                ),
              ),
              if (isToday) ...[
                SizedBox(width: Insets.i8),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Insets.i8,
                    vertical: Insets.i2,
                  ),
                  decoration: BoxDecoration(
                    color: CrologioTheme.primaryColor,
                    borderRadius: BorderRadius.circular(AppRadius.r10),
                  ),
                  child: Text(
                    'Today',
                    style: CrologioTheme.labelSmall.copyWith(
                      color: CrologioTheme.onPrimaryColor,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: Insets.i16),
        ...groupedByHour.entries.map((entry) {
          final hour = entry.key;
          final hourSchedules = entry.value;

          return Padding(
            padding: EdgeInsets.only(bottom: Insets.i16),
            child: hourSchedules.length > 1
                ? _buildGroupCard(context, hour, hourSchedules)
                : ScheduleCard(schedule: hourSchedules.first),
          );
        }),
      ],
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

    return Map.fromEntries(
      grouped.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );
  }

  Widget _buildGroupCard(
    BuildContext context,
    int hour,
    List<ScheduleResponse> schedules,
  ) {
    final uniqueStudents = <String>{};
    for (final schedule in schedules) {
      if (schedule.studentId != null) {
        uniqueStudents.add(schedule.studentId!);
      }
    }

    const groupColor = CrologioTheme.primaryColor;

    return Obx(() {
      final isSelectionMode = controller.isSelectionMode.value;
      final isSelected = schedules.every(
        (s) => controller.selectedScheduleIds.contains(s.id),
      );

      return InkWell(
        onTap: () {
          if (isSelectionMode) {
            _toggleGroupSelection(schedules);
          } else {
            _showGroupDetails(context, hour, schedules);
          }
        },
        borderRadius: BorderRadius.circular(AppRadius.r16),
        child: Container(
          padding: EdgeInsets.all(Insets.i18),
          decoration: BoxDecoration(
            color: isSelected && isSelectionMode
                ? groupColor.withValues(alpha: 0.1)
                : CrologioTheme.surfaceColor,
            borderRadius: BorderRadius.circular(AppRadius.r16),
            border: Border.all(
              color: isSelected && isSelectionMode
                  ? groupColor
                  : groupColor.withValues(alpha: 0.3),
              width: isSelected && isSelectionMode ? 2.5 : 1.5,
            ),
          ),
          child: Row(
            children: [
              if (isSelectionMode)
                Padding(
                  padding: EdgeInsets.only(right: Insets.i14),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? groupColor : Colors.white,
                      borderRadius: BorderRadius.circular(AppRadius.r8),
                      border: Border.all(
                        color: isSelected
                            ? groupColor
                            : CrologioTheme.outlineVariantColor,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.check,
                      size: 20,
                      color: isSelected ? Colors.white : Colors.transparent,
                    ),
                  ),
                ),
              Container(
                padding: EdgeInsets.all(Insets.i12),
                decoration: BoxDecoration(
                  color: groupColor,
                  borderRadius: BorderRadius.circular(AppRadius.r12),
                ),
                child: const Icon(Icons.groups, color: Colors.white, size: 24),
              ),
              SizedBox(width: Insets.i14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${hour.toString().padLeft(2, '0')}:00',
                          style: CrologioTheme.headlineMedium,
                        ),
                        SizedBox(width: Insets.i10),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: Insets.i10,
                            vertical: Insets.i4,
                          ),
                          decoration: BoxDecoration(
                            color: groupColor,
                            borderRadius: BorderRadius.circular(AppRadius.r12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.people,
                                size: 14,
                                color: Colors.white,
                              ),
                              SizedBox(width: Insets.i4),
                              Text(
                                '${uniqueStudents.length} students',
                                style: CrologioTheme.labelSmall.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Insets.i4),
                    Text(
                      'Group session',
                      style: CrologioTheme.bodySmall.copyWith(
                        color: CrologioTheme.onSurfaceVariantColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isSelectionMode)
                Icon(Icons.chevron_right, color: groupColor, size: 28),
            ],
          ),
        ),
      );
    });
  }

  void _toggleGroupSelection(List<ScheduleResponse> schedules) {
    final isSelected = schedules.every(
      (s) => controller.selectedScheduleIds.contains(s.id),
    );

    if (isSelected) {
      for (final schedule in schedules) {
        controller.selectedScheduleIds.remove(schedule.id);
      }
    } else {
      for (final schedule in schedules) {
        if (!controller.selectedScheduleIds.contains(schedule.id)) {
          controller.selectedScheduleIds.add(schedule.id);
        }
      }
    }
  }

  void _showGroupDetails(
    BuildContext context,
    int hour,
    List<ScheduleResponse> schedules,
  ) {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.75),
        decoration: BoxDecoration(
          color: CrologioTheme.surfaceColor,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.r24),
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: Insets.i12),
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: CrologioTheme.outlineVariantColor,
                borderRadius: BorderRadius.circular(AppRadius.r10),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                Insets.i20,
                Insets.i8,
                Insets.i20,
                Insets.i16,
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(Insets.i10),
                    decoration: BoxDecoration(
                      color: CrologioTheme.primaryColor,
                      borderRadius: BorderRadius.circular(AppRadius.r12),
                    ),
                    child: const Icon(
                      Icons.groups,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: Insets.i12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${hour.toString().padLeft(2, '0')}:00 Sessions',
                          style: CrologioTheme.headlineSmall,
                        ),
                        Obx(() {
                          // Re-fetch schedules to get updated data
                          final updatedSchedules = controller.schedules
                              .where(
                                (s) =>
                                    controller.isSameDay(
                                      s.scheduledAt,
                                      schedules.first.scheduledAt,
                                    ) &&
                                    s.scheduledAt.hour == hour,
                              )
                              .toList();

                          return Text(
                            '${updatedSchedules.length} students',
                            style: CrologioTheme.bodySmall.copyWith(
                              color: CrologioTheme.onSurfaceVariantColor,
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: Obx(() {
                // Re-fetch schedules to get updated data
                final updatedSchedules = controller.schedules
                    .where(
                      (s) =>
                          controller.isSameDay(
                            s.scheduledAt,
                            schedules.first.scheduledAt,
                          ) &&
                          s.scheduledAt.hour == hour,
                    )
                    .toList();

                if (updatedSchedules.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.event_busy,
                    title: 'No Sessions',
                    description: 'No sessions at this time',
                  );
                }

                return ListView.separated(
                  padding: EdgeInsets.all(Insets.i20),
                  itemCount: updatedSchedules.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: Insets.i14),
                  itemBuilder: (context, index) {
                    return ScheduleCard(schedule: updatedSchedules[index]);
                  },
                );
              }),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _deleteSelected(BuildContext context) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r16),
        ),
        title: Row(
          children: [
            Icon(Icons.delete_forever, color: CrologioTheme.errorColor),
            SizedBox(width: Insets.i12),
            const Text('Delete Schedules'),
          ],
        ),
        content: Text(
          'Are you sure you want to delete ${controller.selectedScheduleIds.length} schedule${controller.selectedScheduleIds.length > 1 ? 's' : ''}?\n\nThis action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            style: ElevatedButton.styleFrom(
              backgroundColor: CrologioTheme.errorColor,
              foregroundColor: CrologioTheme.onErrorColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r10),
              ),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await controller.deleteSelectedSchedules();
      if (success && context.mounted) {
        Get.back();
      }
    }
  }
}
