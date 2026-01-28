import 'package:intl/intl.dart';
import 'package:crologio/export.dart';

class AddScheduleDialog extends StatelessWidget {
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r10),
      ),
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: Insets.i12,
        vertical: Insets.i16,
      ),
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

class _AddScheduleContentState extends State<_AddScheduleContent>
    with SingleTickerProviderStateMixin {
  final controller = Get.find<CoachDashboardController>();

  late TabController _tabController;
  DateTime? startDate;
  DateTime? endDate;
  int? selectedHour;
  final selectedStudents = <String>[];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    startDate = widget.initialDate;
    selectedHour = widget.initialHour;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool get isSingleSchedule => _tabController.index == 0;

  @override
  Widget build(BuildContext context) {
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    return Container(
      constraints: BoxConstraints(
        maxHeight: isPortrait
            ? MediaQuery.of(context).size.height * 0.92
            : MediaQuery.of(context).size.height * 0.95,
        maxWidth: isPortrait ? double.infinity : 600,
      ),
      margin: EdgeInsets.only(
        left: isPortrait ? Insets.i12 : 0,
        right: isPortrait ? Insets.i12 : 0,
      ),
      decoration: BoxDecoration(
        color: CrologioTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppRadius.r10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildSingleScheduleForm(),
                _buildRecurringScheduleForm(),
              ],
            ),
          ),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(Insets.i16),
      decoration: BoxDecoration(
        color: CrologioTheme.primaryColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r10),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(Insets.i8),
            decoration: BoxDecoration(
              color: CrologioTheme.onPrimaryColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppRadius.r10),
            ),
            child: Icon(
              Icons.event_note,
              color: CrologioTheme.onPrimaryColor,
              size: 22,
            ),
          ),
          SizedBox(width: Insets.i12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Schedule Session',
                  style: CrologioTheme.titleMedium.copyWith(
                    color: CrologioTheme.onPrimaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: Insets.i2),
                Text(
                  isSingleSchedule ? 'One-time session' : 'Recurring sessions',
                  style: CrologioTheme.labelSmall.copyWith(
                    color: CrologioTheme.onPrimaryColor.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.close, color: CrologioTheme.onPrimaryColor),
            onPressed: () => Navigator.pop(context),
            iconSize: 20,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(minWidth: 32, minHeight: 32),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: Insets.i16,
        vertical: Insets.i16,
      ),
      padding: EdgeInsets.all(Insets.i5),
      decoration: BoxDecoration(
        color: CrologioTheme.surfaceVariantColor,
        borderRadius: BorderRadius.circular(AppRadius.r10),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildTabButton(
              index: 0,
              icon: Icons.event,
              label: 'Single',
              isActive: _tabController.index == 0,
            ),
          ),
          SizedBox(width: Insets.i6),
          Expanded(
            child: _buildTabButton(
              index: 1,
              icon: Icons.event_repeat,
              label: 'Recurring',
              isActive: _tabController.index == 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton({
    required int index,
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return InkWell(
      onTap: () {
        _tabController.animateTo(index);
        setState(() {});
      },
      borderRadius: BorderRadius.circular(AppRadius.r12),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Insets.i12,
          vertical: Insets.i10,
        ),
        decoration: BoxDecoration(
          color: isActive ? CrologioTheme.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.r12),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: CrologioTheme.primaryColor.withValues(alpha: 0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isActive
                  ? CrologioTheme.onPrimaryColor
                  : CrologioTheme.onSurfaceVariantColor,
            ),
            SizedBox(width: Insets.i6),
            Text(
              label,
              style: CrologioTheme.labelMedium.copyWith(
                color: isActive
                    ? CrologioTheme.onPrimaryColor
                    : CrologioTheme.onSurfaceVariantColor,
                fontSize: 16,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSingleScheduleForm() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: Insets.i16,
        vertical: Insets.i12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDateCard(
            label: 'Date',
            date: startDate,
            icon: Icons.calendar_today,
            onTap: () => _selectDate(context, true),
          ),
          SizedBox(height: Insets.i14),
          _buildTimeCard(),
          SizedBox(height: Insets.i14),
          _buildStudentSelectionDropdown(),
          SizedBox(height: Insets.i8),
        ],
      ),
    );
  }

  Widget _buildRecurringScheduleForm() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: Insets.i16,
        vertical: Insets.i12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDateCard(
            label: 'Start Date',
            date: startDate,
            icon: Icons.event_available,
            onTap: () => _selectDate(context, true),
          ),
          SizedBox(height: Insets.i14),
          _buildDateCard(
            label: 'End Date',
            date: endDate,
            icon: Icons.event_busy,
            onTap: () => _selectDate(context, false),
            isEndDate: true,
          ),
          SizedBox(height: Insets.i14),
          _buildTimeCard(),
          SizedBox(height: Insets.i14),
          _buildStudentSelectionDropdown(),
          SizedBox(height: Insets.i8),
        ],
      ),
    );
  }

  Widget _buildDateCard({
    required String label,
    required DateTime? date,
    required IconData icon,
    required VoidCallback onTap,
    bool isEndDate = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: CrologioTheme.labelSmall.copyWith(
            color: CrologioTheme.primaryColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: Insets.i8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.r12),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: Insets.i12,
              vertical: Insets.i12,
            ),
            decoration: BoxDecoration(
              color: CrologioTheme.primaryContainerColor.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(AppRadius.r12),
              border: Border.all(
                color: CrologioTheme.primaryColor.withValues(alpha: 0.25),
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(Insets.i8),
                  decoration: BoxDecoration(
                    color: CrologioTheme.primaryColor,
                    borderRadius: BorderRadius.circular(AppRadius.r8),
                  ),
                  child: Icon(
                    icon,
                    color: CrologioTheme.onPrimaryColor,
                    size: 18,
                  ),
                ),
                SizedBox(width: Insets.i12),
                Expanded(
                  child: Text(
                    date != null
                        ? DateFormat('MMM d, yyyy').format(date)
                        : 'Select $label',
                    style: CrologioTheme.bodyMedium.copyWith(
                      color: date != null
                          ? CrologioTheme.onSurfaceColor
                          : CrologioTheme.onSurfaceVariantColor,
                      fontWeight: date != null
                          ? FontWeight.w500
                          : FontWeight.normal,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: CrologioTheme.outlineVariantColor,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Time',
          style: CrologioTheme.labelSmall.copyWith(
            color: CrologioTheme.primaryColor,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        SizedBox(height: Insets.i8),
        InkWell(
          onTap: _showTimeBottomSheet,
          borderRadius: BorderRadius.circular(AppRadius.r10),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: Insets.i12,
              vertical: Insets.i12,
            ),
            decoration: BoxDecoration(
              color: CrologioTheme.primaryContainerColor.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(AppRadius.r10),
              border: Border.all(
                color: CrologioTheme.primaryColor.withValues(alpha: 0.25),
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(Insets.i8),
                  decoration: BoxDecoration(
                    color: CrologioTheme.primaryColor,
                    borderRadius: BorderRadius.circular(AppRadius.r8),
                  ),
                  child: Icon(
                    Icons.access_time,
                    color: CrologioTheme.onPrimaryColor,
                    size: 18,
                  ),
                ),
                SizedBox(width: Insets.i12),
                Expanded(
                  child: Text(
                    selectedHour != null
                        ? '${selectedHour.toString().padLeft(2, '0')}:00'
                        : 'Select time',
                    style: CrologioTheme.bodyMedium.copyWith(
                      color: selectedHour != null
                          ? CrologioTheme.onSurfaceColor
                          : CrologioTheme.onSurfaceVariantColor,
                      fontWeight: selectedHour != null
                          ? FontWeight.w500
                          : FontWeight.normal,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: CrologioTheme.outlineVariantColor,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showTimeBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: CrologioTheme.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r10),
        ),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(Insets.i16),
              decoration: BoxDecoration(
                color: CrologioTheme.primaryColor,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.r10),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.access_time, color: CrologioTheme.onPrimaryColor),
                  SizedBox(width: Insets.i12),
                  Text(
                    'Select Time',
                    style: CrologioTheme.titleMedium.copyWith(
                      color: CrologioTheme.onPrimaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: ListView.builder(
                itemCount: 24,
                itemBuilder: (context, index) {
                  final isSelected = selectedHour == index;
                  return InkWell(
                    onTap: () {
                      setState(() => selectedHour = index);
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: Insets.i16,
                        vertical: Insets.i12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? CrologioTheme.primaryColor.withValues(alpha: 0.1)
                            : Colors.transparent,
                        border: Border(
                          bottom: BorderSide(
                            color: CrologioTheme.outlineVariantColor.withValues(
                              alpha: 0.2,
                            ),
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(Insets.i8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? CrologioTheme.primaryColor
                                  : CrologioTheme.primaryContainerColor
                                        .withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(AppRadius.r8),
                            ),
                            child: Icon(
                              Icons.access_time,
                              color: isSelected
                                  ? CrologioTheme.onPrimaryColor
                                  : CrologioTheme.primaryColor,
                              size: 18,
                            ),
                          ),
                          SizedBox(width: Insets.i16),
                          Text(
                            '${index.toString().padLeft(2, '0')}:00',
                            style: CrologioTheme.titleMedium.copyWith(
                              color: isSelected
                                  ? CrologioTheme.primaryColor
                                  : CrologioTheme.onSurfaceColor,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          if (isSelected)
                            Container(
                              padding: EdgeInsets.all(Insets.i4),
                              decoration: BoxDecoration(
                                color: CrologioTheme.primaryColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.check,
                                color: CrologioTheme.onPrimaryColor,
                                size: 16,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStudentSelectionDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Students',
              style: CrologioTheme.labelSmall.copyWith(
                color: CrologioTheme.primaryColor,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const Spacer(),
            if (selectedStudents.isNotEmpty)
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Insets.i10,
                  vertical: Insets.i4,
                ),
                decoration: BoxDecoration(
                  color: CrologioTheme.primaryColor,
                  borderRadius: BorderRadius.circular(AppRadius.r8),
                ),
                child: Text(
                  '${selectedStudents.length}',
                  style: CrologioTheme.labelSmall.copyWith(
                    color: CrologioTheme.onPrimaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: Insets.i8),
        Obx(() {
          final students = controller.students;

          if (students.isEmpty) {
            return _buildEmptyStudents();
          }

          return Container(
            decoration: BoxDecoration(
              color: CrologioTheme.primaryContainerColor.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(AppRadius.r12),
              border: Border.all(
                color: CrologioTheme.primaryColor.withValues(alpha: 0.25),
                width: 1.5,
              ),
            ),
            child: ExpansionTile(
              collapsedBackgroundColor: CrologioTheme.primaryContainerColor
                  .withValues(alpha: 0.4),

              title: Text(
                selectedStudents.isEmpty
                    ? 'Select students'
                    : '${selectedStudents.length} student${selectedStudents.length > 1 ? 's' : ''} selected',
                style: CrologioTheme.bodyMedium.copyWith(
                  color: selectedStudents.isEmpty
                      ? CrologioTheme.onSurfaceVariantColor
                      : CrologioTheme.onSurfaceColor,
                  fontWeight: selectedStudents.isNotEmpty
                      ? FontWeight.w500
                      : FontWeight.normal,
                ),
              ),
              leading: Container(
                padding: EdgeInsets.all(Insets.i8),
                decoration: BoxDecoration(
                  color: CrologioTheme.primaryColor,
                  borderRadius: BorderRadius.circular(AppRadius.r8),
                ),
                child: Icon(
                  Icons.people,
                  color: CrologioTheme.onPrimaryColor,
                  size: 18,
                ),
              ),
              tilePadding: EdgeInsets.symmetric(
                horizontal: Insets.i12,
                vertical: Insets.i4,
              ),
              childrenPadding: EdgeInsets.symmetric(
                horizontal: Insets.i12,
                vertical: Insets.i8,
              ),
              children: [
                _buildSelectAllOption(students),
                SizedBox(height: Insets.i8),
                Container(
                  constraints: BoxConstraints(maxHeight: 240),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: students.length,
                    separatorBuilder: (_, __) => SizedBox(height: Insets.i6),
                    itemBuilder: (context, index) {
                      final student = students[index];
                      final isSelected = selectedStudents.contains(student.id);
                      final color = student.trainingColor != null
                          ? Color(
                              int.parse(
                                student.trainingColor!.replaceFirst(
                                  '#',
                                  '0xFF',
                                ),
                              ),
                            )
                          : CrologioTheme.primaryColor;

                      return _buildStudentCheckbox(
                        student: student,
                        isSelected: isSelected,
                        color: color,
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSelectAllOption(List students) {
    final allSelected = selectedStudents.length == students.length;

    return InkWell(
      onTap: () {
        setState(() {
          if (allSelected) {
            selectedStudents.clear();
          } else {
            selectedStudents.clear();
            selectedStudents.addAll(students.map((s) => s.id));
          }
        });
      },
      borderRadius: BorderRadius.circular(AppRadius.r8),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Insets.i12,
          vertical: Insets.i10,
        ),
        decoration: BoxDecoration(
          color: allSelected
              ? CrologioTheme.primaryColor.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.r8),
          border: Border.all(
            color: allSelected
                ? CrologioTheme.primaryColor
                : CrologioTheme.outlineVariantColor,
            width: allSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                gradient: allSelected
                    ? LinearGradient(
                        colors: [
                          CrologioTheme.primaryColor,
                          CrologioTheme.primaryColor.withValues(alpha: 0.8),
                        ],
                      )
                    : null,
                color: allSelected ? null : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.r4),
                border: Border.all(
                  color: allSelected
                      ? Colors.transparent
                      : CrologioTheme.outlineVariantColor,
                  width: 1.5,
                ),
              ),
              child: allSelected
                  ? Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            SizedBox(width: Insets.i10),
            Expanded(
              child: Text(
                'Select All',
                style: CrologioTheme.labelMedium.copyWith(
                  fontWeight: allSelected ? FontWeight.w600 : FontWeight.w500,
                  color: CrologioTheme.onSurfaceColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentCheckbox({
    required dynamic student,
    required bool isSelected,
    required Color color,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedStudents.remove(student.id);
          } else {
            selectedStudents.add(student.id);
          }
        });
      },
      borderRadius: BorderRadius.circular(AppRadius.r8),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Insets.i12,
          vertical: Insets.i10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.r8),
          border: Border.all(
            color: isSelected
                ? color.withValues(alpha: 0.4)
                : CrologioTheme.outlineVariantColor,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: isSelected ? color : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.r4),
                border: Border.all(
                  color: isSelected ? Colors.transparent : color,
                  width: isSelected ? 0 : 1.5,
                ),
              ),
              child: isSelected
                  ? Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            SizedBox(width: Insets.i10),
            Container(
              padding: EdgeInsets.all(Insets.i6),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(AppRadius.r8),
              ),
              child: Icon(Icons.person, color: Colors.white, size: 14),
            ),
            SizedBox(width: Insets.i10),
            Expanded(
              child: Text(
                '${student.firstName} ${student.lastName}',
                style: CrologioTheme.labelSmall.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: CrologioTheme.onSurfaceColor,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyStudents() {
    return Container(
      padding: EdgeInsets.all(Insets.i24),
      decoration: BoxDecoration(
        color: CrologioTheme.surfaceVariantColor,
        borderRadius: BorderRadius.circular(AppRadius.r12),
        border: Border.all(color: CrologioTheme.outlineVariantColor),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.people_outline,
            size: 40,
            color: CrologioTheme.onSurfaceVariantColor,
          ),
          SizedBox(height: Insets.i8),
          Text(
            'No students available',
            style: CrologioTheme.labelMedium.copyWith(
              color: CrologioTheme.onSurfaceVariantColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: EdgeInsets.all(Insets.i16),
      decoration: BoxDecoration(
        color: CrologioTheme.surfaceColor,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppRadius.r10),
        ),
        border: Border(
          top: BorderSide(
            color: CrologioTheme.outlineVariantColor.withValues(alpha: 0.3),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: SecondaryButton(
              text: "Cancel",
              onPressed: () => Navigator.pop(context),
            ),
          ),
          SizedBox(width: Insets.i12),
          Expanded(
            flex: 2,
            child: PrimaryButton(
              activeBackgroundColor: CrologioTheme.primaryColor,
              inactiveBackgroundColor: CrologioTheme.disabledColor,
              activeTextStyle: context.textTheme.titleMedium?.copyWith(
                color: CrologioTheme.onPrimaryColor,
                fontSize: AppSizes.s16,
              ),
              icon: Icons.check,
              activeIconColor: CrologioTheme.onPrimaryColor,
              text: isSingleSchedule ? 'Add Schedule' : 'Add Recurring',
              isLoading: isLoading,
              onPressed: _isFormValid() && !isLoading ? _handleSubmit : null,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    DateTime initialDate;
    DateTime firstDate = DateTime.now();
    DateTime lastDate = DateTime.now().add(const Duration(days: 365));

    if (isStartDate) {
      initialDate = startDate ?? DateTime.now();
    } else {
      if (startDate != null && !isSingleSchedule) {
        initialDate = _getNextWeekSameDay(startDate!);
        firstDate = initialDate;
      } else {
        initialDate = endDate ?? (startDate ?? DateTime.now());
      }
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      selectableDayPredicate: !isStartDate && !isSingleSchedule
          ? (DateTime date) => _isValidRecurringEndDate(date)
          : null,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: CrologioTheme.primaryColor,
              onPrimary: CrologioTheme.onPrimaryColor,
              surface: CrologioTheme.surfaceColor,
              onSurface: CrologioTheme.onSurfaceColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          startDate = picked;
          endDate = null;
        } else {
          endDate = picked;
        }
      });
    }
  }

  DateTime _getNextWeekSameDay(DateTime date) {
    return date.add(const Duration(days: 7));
  }

  bool _isValidRecurringEndDate(DateTime date) {
    if (startDate == null) return true;

    final dayOfWeek = startDate!.weekday;
    return date.weekday == dayOfWeek && date.isAfter(startDate!);
  }

  bool _isFormValid() {
    if (selectedHour == null || selectedStudents.isEmpty || startDate == null) {
      return false;
    }
    if (!isSingleSchedule) {
      if (endDate == null) return false;
      if (endDate!.isBefore(startDate!)) return false;
    }
    return true;
  }

  Future<void> _handleSubmit() async {
    if (!_isFormValid()) return;

    setState(() => isLoading = true);

    try {
      final userId = getStorageService.getUserData()?.id;
      if (userId == null) throw Exception('User not authenticated');

      if (isSingleSchedule) {
        final dateTime = DateTime(
          startDate!.year,
          startDate!.month,
          startDate!.day,
          selectedHour!,
        );

        await coachDashboardApiClient.addSingleSchedule(
          coachId: userId,
          studentIds: selectedStudents,
          date: dateTime,
          timezone: DateTime.now().toLocal().timeZoneName,
        );
      } else {
        final startDateTime = DateTime(
          startDate!.year,
          startDate!.month,
          startDate!.day,
          selectedHour!,
          0,
          0,
        );

        final endDateTime = DateTime(
          endDate!.year,
          endDate!.month,
          endDate!.day,
          selectedHour!,
          59,
          59,
        );

        await coachDashboardApiClient.addRecurringSchedule(
          coachId: userId,
          studentIds: selectedStudents,
          startDate: startDateTime,
          endDate: endDateTime,
          hour: selectedHour!,
          timezone: DateTime.now().toLocal().timeZoneName,
        );
      }

      await controller.fetchSchedules();

      if (mounted) {
        Navigator.pop(context);
        ShowCustomToast().showSuccessToast(
          description:
              '${isSingleSchedule ? 'Schedule' : 'Recurring schedule'} added successfully',
        );
      }
    } catch (e) {
      ShowCustomToast().showErrorToast(description: 'Failed to add schedule');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }
}
