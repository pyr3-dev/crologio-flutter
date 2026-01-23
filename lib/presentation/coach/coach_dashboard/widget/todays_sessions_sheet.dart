import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:intl/intl.dart';
import '../../../../apis/dashboard_api_client.dart';
import '../../../../export.dart';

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
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 50,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          // Header
          _buildHeader(context),

          const Divider(height: 1),

          // Selection controls
          _buildSelectionControls(),

          // Session count info
          _buildSessionCountInfo(),

          // Content
          Expanded(child: _buildContent(context)),
        ],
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
                  tooltip: 'Cancel selection',
                ),
              );
            }
            return Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF0284C7).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFF0284C7), size: 24),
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
              return Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              );
            }),
          ),
          Obx(() {
            if (controller.isSelectionMode.value) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.red.shade500,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.delete_sweep, color: Colors.white),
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

      // Get ALL schedule IDs (both grouped and individual)
      final allScheduleIds = schedules.map((s) => s.id).toList();

      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: controller.isSelectionMode.value ? null : 0,
        child: controller.isSelectionMode.value
            ? Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF0284C7).withOpacity(0.05),
                      const Color(0xFF02C7A8).withOpacity(0.05),
                    ],
                  ),
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade200),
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
                      activeColor: const Color(0xFF0284C7),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Select All',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const Spacer(),
                    if (controller.selectedScheduleIds.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0284C7),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${controller.selectedScheduleIds.length} / ${allScheduleIds.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Row(
          children: [
            if (!controller.isSelectionMode.value)
              Expanded(
                child: Text(
                  _getDateRangeText(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            if (!controller.isSelectionMode.value) const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF0284C7).withOpacity(0.1),
                    const Color(0xFF02C7A8).withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF0284C7).withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.event_note,
                    size: 16,
                    color: const Color(0xFF0284C7),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$count ${count == 1 ? 'session' : 'sessions'}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color(0xFF0284C7),
                    ),
                  ),
                ],
              ),
            ),
            if (!controller.isSelectionMode.value) ...[
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0284C7).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.checklist,
                    size: 20,
                    color: Color(0xFF0284C7),
                  ),
                  onPressed: () => controller.toggleSelectionMode(),
                  tooltip: 'Select mode',
                  padding: const EdgeInsets.all(8),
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
        return _buildEmptyState();
      }

      // Group by date
      final groupedByDate = _groupSchedulesByDate(schedules);

      return ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: groupedByDate.length,
        separatorBuilder: (context, index) => const SizedBox(height: 24),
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
        // Date header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isToday
                  ? [
                      const Color(0xFF02C7A8).withOpacity(0.15),
                      const Color(0xFF02C7A8).withOpacity(0.05),
                    ]
                  : [
                      const Color(0xFF0284C7).withOpacity(0.15),
                      const Color(0xFF0284C7).withOpacity(0.05),
                    ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isToday
                  ? const Color(0xFF02C7A8).withOpacity(0.3)
                  : const Color(0xFF0284C7).withOpacity(0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.calendar_today,
                size: 16,
                color: isToday
                    ? const Color(0xFF02C7A8)
                    : const Color(0xFF0284C7),
              ),
              const SizedBox(width: 8),
              Text(
                DateFormat('EEEE, MMMM d').format(date),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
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
        const SizedBox(height: 16),

        // Hour groups
        ...groupedByHour.entries.map((entry) {
          final hour = entry.key;
          final hourSchedules = entry.value;

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: hourSchedules.length > 1
                ? _buildGroupCard(context, hour, hourSchedules)
                : _buildIndividualCard(context, hourSchedules.first),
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

    const groupColor = Color(0xFF02C7A8);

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
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                groupColor.withOpacity(0.08),
                groupColor.withOpacity(0.03),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected && isSelectionMode
                  ? const Color(0xFF0284C7)
                  : groupColor.withOpacity(0.3),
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
          child: Row(
            children: [
              if (isSelectionMode)
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF0284C7)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF0284C7)
                            : Colors.grey.shade300,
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
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [groupColor, groupColor.withOpacity(0.8)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: groupColor.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(Icons.groups, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${hour.toString().padLeft(2, '0')}:00',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF02C7A8), Color(0xFF0284C7)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.people,
                                size: 14,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${uniqueStudents.length} students',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Group session',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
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

  Widget _buildIndividualCard(BuildContext context, ScheduleResponse schedule) {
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
            : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(18),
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
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF0284C7)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF0284C7)
                                : Colors.grey.shade300,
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
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color, color.withOpacity(0.8)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          studentName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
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
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (!isSelectionMode && schedule.invoice != null)
                    _buildInvoiceBadge(schedule.invoice!),
                ],
              ),
              if (!isSelectionMode) ...[
                const SizedBox(height: 14),
                _buildActionButtons(context, schedule, color),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildActionButtons(
    BuildContext context,
    ScheduleResponse schedule,
    Color color,
  ) {
    return Row(
      children: [
        const Spacer(),
        if (schedule.invoice == null)
          _buildActionButton(
            icon: Icons.receipt,
            label: 'Invoice',
            color: color,
            onTap: () => _createInvoice(context, schedule),
          ),
        if (schedule.invoice != null && schedule.invoice!.status != 'paid') ...[
          _buildActionButton(
            icon: Icons.email,
            label: 'Send',
            color: color,
            onTap: () => _sendInvoice(context, schedule.invoice!),
          ),
          const SizedBox(width: 8),
          _buildActionButton(
            icon: Icons.check_circle,
            label: 'Paid',
            color: Colors.green,
            onTap: () => _markAsPaid(context, schedule.invoice!),
          ),
        ],
        const SizedBox(width: 8),
        _buildActionButton(
          icon: Icons.delete,
          label: null,
          color: Colors.red,
          onTap: () => _deleteSchedule(context, schedule),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    String? label,
    required Color color,
    required VoidCallback onTap,
  }) {
    if (label == null) {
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

  Widget _buildInvoiceBadge(Invoice invoice) {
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon, size: 14, color: statusColor),
          const SizedBox(width: 6),
          Text(
            statusText,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: statusColor,
            ),
          ),
        ],
      ),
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
            Text(
              emptyMessage,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              emptyDescription,
              style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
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
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 50,
              height: 5,
              decoration: BoxDecoration(
color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF02C7A8), Color(0xFF0284C7)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.groups,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${hour.toString().padLeft(2, '0')}:00 Sessions',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
Text(
                          '${schedules.length} students',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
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
              child: ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: schedules.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  return _buildIndividualCard(context, schedules[index]);
                },
              ),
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.delete_forever, color: Colors.red),
            SizedBox(width: 12),
            Text('Delete Schedules'),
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
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

if (confirmed == true) {
      await controller.deleteSelectedSchedules();
    }
  }

  Future<void> _createInvoice(
    BuildContext context,
    ScheduleResponse schedule,
  ) async {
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

  Future<void> _sendInvoice(BuildContext context, Invoice invoice) async {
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

  Future<void> _markAsPaid(BuildContext context, Invoice invoice) async {
    try {
      ShowCustomToast().showSuccessToast(description: 'Marking as paid...');
      await InvoiceApiClient().markAsPaid(invoice.id);
      await controller.fetchSchedules();
      ShowCustomToast().showSuccessToast(description: 'Invoice marked as paid');
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to mark as paid');
}
  }
Future<void> _deleteSchedule(
    BuildContext context,
    ScheduleResponse schedule,
  ) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.delete, color: Colors.red),
            SizedBox(width: 12),
            Text('Delete Schedule'),
          ],
        ),
        content: const Text(
          'Are you sure you want to delete this schedule?\n\nThis action cannot be undone.',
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
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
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
class TodaysSessionsSheet extends StatelessWidget {
  const TodaysSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoachDashboardController>();

    return BaseSessionsSheet(
      title: "Today's Sessions",
      icon: Icons.today,
      getSchedules: () {
        final today = DateTime.now();
        return controller.getSchedulesForDate(today);
      },
      emptyMessage: 'No Sessions Today',
      emptyDescription: 'There are no sessions scheduled for today',
    );
  }
}


class UpcomingSessionsSheet extends StatelessWidget {
  const UpcomingSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoachDashboardController>();

    return BaseSessionsSheet(
      title: 'Upcoming Sessions',
      icon: Icons.upcoming,
      getSchedules: () {
        final now = DateTime.now();
        final weekStart = now.subtract(Duration(days: now.weekday - 1));
        final weekEnd = weekStart.add(const Duration(days: 6));

        return controller.schedules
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
      },
      emptyMessage: 'No Upcoming Sessions',
      emptyDescription: 'No sessions scheduled for this week',
    );
  }
}

class MonthSessionsSheet extends StatelessWidget {
  const MonthSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoachDashboardController>();

    return BaseSessionsSheet(
      title: 'Monthly Sessions',
      icon: Icons.calendar_month,
      getSchedules: () {
        final now = DateTime.now();
        return controller.schedules
            .where(
              (schedule) =>
                  schedule.scheduledAt.month == now.month &&
                  schedule.scheduledAt.year == now.year,
            )
            .toList()
          ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
      },
      emptyMessage: 'No Sessions This Month',
      emptyDescription: 'No sessions scheduled for this month',
    );
  }
}
