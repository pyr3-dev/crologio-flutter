import 'package:crologio/export.dart';
import 'package:crologio/models/coach/coach_student_response.dart';
import 'package:crologio/presentation/coach/students/coach_students_controller.dart';

class CoachStudentsScreen extends GetView<CoachStudentsController> {
  CoachStudentsScreen({super.key});

  static const Color appBarBlue = Color(0xFF1F4D6A);
  static const Color scaffoldBg = Color(0xFFF3F3F3);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CoachDrawer(),
      backgroundColor: scaffoldBg,
      appBar: _appBar(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.hasError.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Failed to load data',
                  style: context.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: controller.fetchData,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return SafeArea(
          child: RefreshIndicator(
            onRefresh: controller.fetchData,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionHeader(
                    context: context,
                    title: "Student List",
                    trailing: Row(
                      children: [
                        _greenPlusButton(onTap: controller.onAddStudent),
                        const SizedBox(width: 14),
                        Obx(
                          () => InkWell(
                            onTap: controller.toggleSearch,
                            child: Icon(
                              controller.isSearching.value
                                  ? Icons.close
                                  : Icons.search,
                              size: 26,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Obx(
                          () => InkWell(
                            onTap: controller.toggleStudents,
                            child: Icon(
                              controller.studentsExpanded.value
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              size: 34,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Search Field
                  Obx(() {
                    if (!controller.isSearching.value) {
                      return const SizedBox();
                    }
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                      child: TextField(
                        controller: controller.searchController,
                        onChanged: controller.onSearchChanged,
                        autofocus: true,
                        decoration: InputDecoration(
                          hintText: 'Search by name or email...',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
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
                            borderSide: BorderSide(
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 14),
                  Obx(() {
                    if (!controller.studentsExpanded.value) {
                      return const SizedBox();
                    }
                    final students = controller.filteredStudents;
                    if (students.isEmpty) {
                      return _emptyState(
                        controller.searchQuery.value.isNotEmpty
                            ? 'No students match your search'
                            : 'No students found',
                      );
                    }
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: students.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final student = students[index];
                        final studentData = controller.getStudentData(
                          student.id,
                        );
                        return _studentCard(student, studentData);
                      },
                    );
                  }),
                  const SizedBox(height: 26),

                  // Groups Header
                  _groupsHeader(),
                  const SizedBox(height: 14),

                  Obx(() {
                    if (!controller.groupsExpanded.value) {
                      return const SizedBox();
                    }
                    if (controller.groups.isEmpty) {
                      return _emptyState('No groups found');
                    }
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: controller.groups.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final group = controller.groups[index];
                        return _groupCard(group);
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // ---------------- APP BAR ----------------
  PreferredSizeWidget _appBar() {
    return AppBar(
      backgroundColor: appBarBlue,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 8,
      title: Row(
        children: [
          const SizedBox(width: 6),
          InkWell(
            onTap: () => _scaffoldKey.currentState?.openDrawer(),
            child: const Icon(
              Icons.menu_rounded,
              size: 30,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 14),
          const Text(
            "Students",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          Stack(
            clipBehavior: Clip.none,
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage("assets/images/person.png"),
              ),
              Positioned(
                right: -2,
                bottom: -2,
                child: Container(
                  height: 18,
                  width: 18,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "1",
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
        ],
      ),
    );
  }

  // ---------------- SECTION HEADER ----------------
  Widget _sectionHeader({
    required BuildContext context,
    required String title,
    Widget? trailing,
  }) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      child: Row(
        children: [
          Text(title, style: context.textTheme.headlineLarge?.copyWith()),
          const Spacer(),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _greenPlusButton({required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 34,
        width: 34,
        decoration: BoxDecoration(
          color: const Color(0xFF83F28E),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(Icons.add, size: 22, color: Colors.black),
      ),
    );
  }

  Widget _emptyState(String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Icon(Icons.people_outline, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              message,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- STUDENT CARD ----------------
  Widget _studentCard(CoachStudent student, StudentData? studentData) {
    final cardColor = student.studentColor.withValues(alpha: 0.2);
    final borderColor = student.studentColor;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 18, 14, 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 1.2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 38,
            backgroundColor: student.studentColor,
            child:
                student.profilePictureUrl != null &&
                    student.profilePictureUrl!.isNotEmpty
                ? ClipOval(
                    child: Image.network(
                      student.profilePictureUrl!,
                      width: 76,
                      height: 76,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _avatarInitials(student),
                    ),
                  )
                : _avatarInitials(student),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        student.fullName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (student.pendingRegistration)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Pending',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  student.email,
                  style: const TextStyle(fontSize: 13.5, color: Colors.black87),
                ),
                const SizedBox(height: 14),
                const Text(
                  "CLOSEST TRAINING TIME",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  controller.formatClosestTrainingDate(
                    studentData?.closestTrainingDate,
                  ),
                  style: const TextStyle(fontSize: 13.5),
                ),
                const SizedBox(height: 14),
                const Text(
                  "Total Hours",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  controller.formatTotalHours(studentData?.totalHours),
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => controller.onEditStudent(student),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFF83F28E),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.edit, size: 18),
                              SizedBox(width: 8),
                              Text(
                                "Bearbeiten",
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: () => controller.onDeleteStudent(student),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        height: 40,
                        width: 46,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6B6B),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.delete, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatarInitials(CoachStudent student) {
    final initials =
        '${student.firstName.isNotEmpty ? student.firstName[0] : ''}${student.lastName.isNotEmpty ? student.lastName[0] : ''}'
            .toUpperCase();
    return Text(
      initials,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  // ---------------- GROUPS HEADER ----------------
  Widget _groupsHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      child: Row(
        children: [
          const Text(
            "Groups List",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          Obx(
            () => InkWell(
              onTap: controller.toggleGroups,
              child: Icon(
                controller.groupsExpanded.value
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                size: 34,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- GROUP CARD ----------------
  Widget _groupCard(CoachGroup group) {
    final cardColor = group.groupColor.withValues(alpha: 0.2);
    final borderColor = group.groupColor;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "CLOSEST TRAINING TIME",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      controller.formatClosestTrainingDate(
                        group.closestSchedule,
                      ),
                      style: const TextStyle(fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  InkWell(
                    onTap: () => controller.onChangeGroupColor(group),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      height: 42,
                      width: 42,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.format_color_fill_sharp,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () => controller.onDeleteGroup(group),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      height: 42,
                      width: 42,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.delete,
                        color: Color(0xFFE74C3C),
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 18),
          const Text(
            "Students",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: group.members
                .map((member) => _studentPill(member.student))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _studentPill(GroupStudent student) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: student.studentColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        student.fullName,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 13,
          color: Colors.black,
        ),
      ),
    );
  }
}
