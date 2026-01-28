// ignore_for_file: unused_element

import 'package:crologio/presentation/student/settings/setting_controller.dart';
import 'package:crologio/presentation/student/drawer/student_drawer.dart';
import 'package:crologio/widgets/global_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingScreen extends GetView<SettingController> {
  SettingScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: StudentDrawer(),
      appBar: GlobalAppbar(
        title: 'Settings',
        backgroundColor: Color(0xFF1F4D6A),
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Column(
          children: [
            // _topHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 18),
                    _profileCard(context),
                    const SizedBox(height: 10),
                    Divider(
                      thickness: 1,
                      color: Colors.black.withValues(alpha: .5),
                    ),
                    const SizedBox(height: 10),
                    _actionButtonsRow(context),
                    const SizedBox(height: 18),
                    _sectionTitle(context, "Personal"),
                    _personalForm(context),
                    const SizedBox(height: 18),
                    _sectionTitle(context, "Address Information"),
                    _addressForm(context),
                    const SizedBox(height: 18),
                    _changePasswordBtn(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- TOP BAR ----------------
  // Widget _topHeader(BuildContext context) {
  //   return Container(
  //     height: 92,
  //     padding: const EdgeInsets.symmetric(horizontal: 16),
  //     decoration: const BoxDecoration(
  //       color: Color(0xFF1F4866),
  //       borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
  //     ),
  //     child: Row(
  //       children: [
  //         InkWell(
  //           onTap: () => Get.back(),
  //           borderRadius: BorderRadius.circular(10),
  //           child: const Padding(
  //             padding: EdgeInsets.all(8.0),
  //             child: Icon(Icons.menu, color: Colors.white),
  //           ),
  //         ),
  //         const SizedBox(width: 10),
  //         const Text(
  //           "Settings",
  //           style: TextStyle(
  //             color: Colors.white,
  //             fontSize: 20,
  //             fontWeight: FontWeight.w700,
  //           ),
  //         ),
  //         const Spacer(),
  //         Stack(
  //           children: [
  //             const CircleAvatar(
  //               radius: 20,
  //               backgroundColor: Colors.white,
  //               child: Icon(Icons.person, color: Color(0xFF1F4866)),
  //             ),
  //             Positioned(
  //               right: 0,
  //               top: 0,
  //               child: Container(
  //                 width: 18,
  //                 height: 18,
  //                 alignment: Alignment.center,
  //                 decoration: const BoxDecoration(
  //                   color: Colors.red,
  //                   shape: BoxShape.circle,
  //                 ),
  //                 child: const Text(
  //                   "1",
  //                   style: TextStyle(
  //                     fontSize: 11,
  //                     color: Colors.white,
  //                     fontWeight: FontWeight.bold,
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget _topHeader(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Color(0xFF1F4866),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => _scaffoldKey.currentState!.openDrawer(),
            icon: const Icon(Icons.menu, color: Colors.white),
          ),
          const SizedBox(width: 6),
          const Expanded(
            child: Text(
              "Invite Students",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          Stack(
            children: [
              const CircleAvatar(
                radius: 19,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 17,
                  backgroundImage: AssetImage("assets/images/profile.png"),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  height: 16,
                  width: 16,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    "1",
                    style: TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- PROFILE CARD ----------------
  Widget _profileCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(14),
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.circular(16),
      //   boxShadow: [
      //     BoxShadow(
      //       blurRadius: 18,
      //       spreadRadius: 0,
      //       offset: const Offset(0, 8),
      //       color: Colors.black.withValues(alpha: 0.06),
      //     ),
      //   ],
      // ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              const CircleAvatar(
                radius: 61,
                backgroundImage: AssetImage("assets/images/sec_person.png"),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  Text(
                    "Profile Picture",
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "ideally at 150x150 px\nmust be not more than 5 MB.\nonly .jpg, .png, .webp and\n.jpeg formats allowed",
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.35,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ],
          ),
          // const SizedBox(width: 14),

          // Expanded(
          //   child: Column(
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: const [
          //       Text(
          //         "Profile Picture",
          //         style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          //       ),
          //       SizedBox(height: 4),
          //       Text(
          //         "ideally at 150x150 px\nmust be not more than 5 MB.\nonly .jpg, .png, .webp and\n.jpeg formats allowed",
          //         style: TextStyle(
          //           fontSize: 11,
          //           height: 1.35,
          //           color: Colors.black54,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          const SizedBox(width: 40),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: _pillButton(
                context: context,
                text: "Change",
                onTap: controller.onChangePassword, // handled below
                color: Color(0xFFE24CFF),
                textColor: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- ACTION BUTTONS ----------------
  Widget _actionButtonsRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _squareIconButton(
            icon: Icons.delete,
            bg: const Color(0xFFFF6B6B),
            onTap: controller.onDelete.call,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _pillButton(
              context: context,
              text: "Cancel",
              onTap: controller.onCancel,
              color: Colors.white,
              textColor: Colors.black,
              border: Border.all(color: const Color(0xFFE4E6EA)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _pillButton(
              context: context,
              text: "Save",
              onTap: controller.onSaveButton,
              color: const Color(0xFF4763FF),
              textColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _squareIconButton({
    required IconData icon,
    required Color bg,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 56,
        height: 40,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }

  static Widget _pillButton({
    required BuildContext context,
    required String text,
    VoidCallback? onTap,
    required Color color,
    required Color textColor,
    Border? border,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: border,
        ),
        child: Text(
          text,
          style: context.textTheme.titleLarge?.copyWith(color: textColor),
        ),
      ),
    );
  }

  // ---------------- SECTION TITLE ----------------
  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ---------------- PERSONAL FORM ----------------
  Widget _personalForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          _inputField(label: "DTB ID-Nr.", controller: controller.dtbIdCtrl),
          const SizedBox(height: 12),
          _inputField(
            label: "Leistungsklasse (LK)",
            controller: controller.lkCtrl,
          ),
          const SizedBox(height: 12),
          _inputField(label: "About Me", controller: controller.aboutMeCtrl),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _inputField(
                  label: "First Name",
                  controller: controller.firstNameCtrl,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _inputField(
                  label: "Last Name",
                  controller: controller.lastNameCtrl,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _inputField(
                  label: "Email",
                  controller: controller.emailCtrl,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _inputField(
                  label: "Phone Number",
                  controller: controller.phoneCtrl,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- ADDRESS FORM ----------------
  Widget _addressForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _inputField(
                  label: "Street",
                  controller: controller.streetCtrl,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _inputField(
                  label: "House Number",
                  controller: controller.houseNoCtrl,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _inputField(
                  label: "City",
                  controller: controller.cityCtrl,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _inputField(
                  label: "Postal Code",
                  controller: controller.postalCodeCtrl,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _inputField(
                  label: "Country",
                  controller: controller.countryCtrl,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _inputField(
                  label: "User Role",
                  controller: controller.userRoleCtrl,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- INPUT FIELD ----------------
  Widget _inputField({
    required String label,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: "Not set",
            hintStyle: const TextStyle(color: Colors.black38, fontSize: 13),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.black.withValues(alpha: 0.15),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFF4763FF),
                width: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------- CHANGE PASSWORD BUTTON ----------------
  Widget _changePasswordBtn(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Align(
        alignment: Alignment.centerRight, // ✅ right side
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.5, // ✅ half screen
          child: InkWell(
            onTap: controller.onChangePassword,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFB049FF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                "Change Password",
                style: context.textTheme.titleLarge?.copyWith(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
