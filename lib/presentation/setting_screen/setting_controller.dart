import 'package:crologio/routing/app_routes.dart';
import 'package:crologio/widgets/court_book-bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  // Text Controllers
  final dtbIdCtrl = TextEditingController();
  final lkCtrl = TextEditingController();
  final aboutMeCtrl = TextEditingController();
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  final streetCtrl = TextEditingController();
  final houseNoCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final postalCodeCtrl = TextEditingController();
  final countryCtrl = TextEditingController();
  final userRoleCtrl = TextEditingController();

  final profileImagePath = ''.obs;

  // actions
  void onChangeProfile() {
    Get.snackbar("Profile", "Change profile clicked");
  }

  // @override
  // void onDelete() {
  //   Get.snackbar("Action", "Delete clicked");
  // }

  void onCancel() {
    Get.back();
  }

  void onSave() {
    Get.snackbar("Saved", "Settings saved successfully!");
    
  }
   void onChangePassword() {
    // Get.toNamed(AppRoutes.courtBook);
     CourtBookBottomSheet.open();
    // Get.snackbar("Password", "Change password clicked");
  }

  void onSaveButton() {
    Get.toNamed(AppRoutes.student);
    
    // Get.snackbar("Password", "Change password clicked");
  }

  @override
  void onClose() {
    dtbIdCtrl.dispose();
    lkCtrl.dispose();
    aboutMeCtrl.dispose();
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();

    streetCtrl.dispose();
    houseNoCtrl.dispose();
    cityCtrl.dispose();
    postalCodeCtrl.dispose();
    countryCtrl.dispose();
    userRoleCtrl.dispose();
    super.onClose();
  }
}
