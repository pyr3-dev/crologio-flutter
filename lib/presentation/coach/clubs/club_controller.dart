import 'package:crologio/presentation/coach/club_detail/club_detail_binding.dart';
import 'package:crologio/presentation/coach/club_detail/club_detail_screen.dart';
import 'package:crologio/presentation/coach/clubs/club_model.dart';

import 'package:crologio/export.dart';

class ClubsController extends GetxController {
  final RxList<ClubUIModel> clubs = <ClubUIModel>[].obs;
  final RxString search = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadClubs();
  }

  void loadClubs() {
    clubs.assignAll([
      ClubUIModel(
        title: "Joshua Justo",
        description:
            "A club from Berlin that has a lot to offer and with well maintained facilities...",
        location: "Berlin",
        members: "5-10 members",
        fees: "100 - 200",
      ),
      ClubUIModel(
        title: "Elite Sports Club",
        description:
            "Premium club with professional training sessions and friendly community...",
        location: "Munich",
        members: "10-25 members",
        fees: "200 - 400",
      ),
    ]);
  }

  void onSearchChanged(String value) {
    search.value = value;
  }

  List<ClubUIModel> get filteredClubs {
    final q = search.value.trim().toLowerCase();
    if (q.isEmpty) return clubs;
    return clubs.where((c) => c.title.toLowerCase().contains(q)).toList();
  }

  void openDetails(ClubUIModel club) {
    // ✅ detail binding load
    ClubDetailBinding().dependencies();

    // ✅ BottomSheet open (static UI)
    Get.bottomSheet(
      const ClubDetailScreen(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.transparent,
    );
  }

  void connect(ClubUIModel club) {
    Get.toNamed(
      AppRoutes.invoices,
    ); // Get.snackbar("Connect", "Request sent to ${club.title}");
  }
}
