import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentController extends GetxController {
  final RxBool groupsExpanded = true.obs;

  // Dummy data
  final String studentName = "john doe";
  final String email = "jjustoe04@gmail.com";
  final String closestTime = "Mon. 8 - 9 Uhr 15.9.2025";
  final String totalHours = "12 hours";

  final List<String> groupStudents = [
    "John Doe",
    "asdas asd",
    "noob student",
  ];

  void onAddStudent() {
    Get.snackbar("Add", "Add student clicked");
  }

  void onEditStudent() {
    Get.snackbar("Edit", "Edit student clicked");
  }

  void onDeleteStudent() {
    Get.snackbar("Delete", "Delete clicked");
  }

  void toggleGroups() {
    groupsExpanded.value = !groupsExpanded.value;
  }

  Color pillColor(String text) {
    if (text.toLowerCase().contains("john")) return const Color(0xFFF7931E);
    if (text.toLowerCase().contains("asdas")) return const Color(0xFF57C3B1);
    return const Color(0xFFF7931E);
  }
}
