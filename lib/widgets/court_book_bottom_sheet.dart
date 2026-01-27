import 'package:crologio/presentation/court_book_screen/court_book_binding.dart';
import 'package:crologio/presentation/court_book_screen/court_book_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class CourtBookBottomSheet {
  static void open() {
    CourtBookBinding().dependencies();

    Get.bottomSheet(
      const CourtBookScreen(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.60),
      enterBottomSheetDuration: const Duration(milliseconds: 250),
      exitBottomSheetDuration: const Duration(milliseconds: 250),
    );
  }
}
