import 'package:crologio/presentation/student_screen/student_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentScreen extends GetView<StudentController> {
  const StudentScreen({super.key});

  static const Color appBarBlue = Color(0xFF1F4D6A);
  static const Color scaffoldBg = Color(0xFFF3F3F3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: _appBar(),
      body: SingleChildScrollView(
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
                  const Icon(Icons.search, size: 26),
                  const SizedBox(width: 12),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 30),
                ],
              ),
            ),

            const SizedBox(height: 14),
            _studentCard(),
            const SizedBox(height: 26),

            // Groups Header
            _groupsHeader(),
            const SizedBox(height: 14),

            Obx(() {
              if (!controller.groupsExpanded.value) return const SizedBox();
              return _groupCard();
            }),
          ],
        ),
      ),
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
            onTap: () => Get.back(),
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
                backgroundImage: AssetImage("assets/images/avatar.png"),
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

  // ---------------- STUDENT CARD ----------------
  Widget _studentCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(14, 18, 14, 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF7C8C8),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.redAccent, width: 1.2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 38,
              backgroundColor: Colors.transparent,
              child: ClipOval(
                child: Image.asset(
                  "assets/images/sec_person.png",
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.studentName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    controller.email,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Colors.black87,
                    ),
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
                    controller.closestTime,
                    style: const TextStyle(fontSize: 13.5),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    "Total Hours",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    controller.totalHours,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: controller.onEditStudent,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 40,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFF83F28E),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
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
                        onTap: controller.onDeleteStudent,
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
  Widget _groupCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
        decoration: BoxDecoration(
          color: const Color(0xFFECEBFF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFA9A4FF), width: 1.2),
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
                        controller.closestTime,
                        style: const TextStyle(fontSize: 13.5),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    InkWell(
                      onTap: controller.onEditStudent,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.edit, size: 28),
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: controller.onDeleteStudent,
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
              children: controller.groupStudents
                  .map((e) => _studentPill(e))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _studentPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: controller.pillColor(text),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 13,
          color: Colors.black,
        ),
      ),
    );
  }
}
