import 'package:get/get.dart';

class CourtBookController extends GetxController {
  final RxInt selectedIndex = (-1).obs;

  bool get isPlayerSelected => selectedIndex.value != -1;

  void selectPlayer(int index) {
    if (selectedIndex.value == index) {
      selectedIndex.value = -1;
    } else {
      selectedIndex.value = index;
    }
  }

  void onCloseTap() => Get.back();

  void onBookTap() {
    if (!isPlayerSelected) return;

    Get.snackbar("Booked", "Court booked successfully!");
    Get.back();
  }
}
