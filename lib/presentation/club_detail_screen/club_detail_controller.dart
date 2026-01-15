import 'package:crologio/presentation/club_detail_screen/club_detail_model.dart';
import 'package:get/get.dart';

class ClubDetailController extends GetxController {
  late ClubDetailModel club;

  @override
  void onInit() {
    super.onInit();

    // Static Dummy data
    club = ClubDetailModel(
      name: "Joshua Justo",
      description:
          "A club from Berlin that has a lot to offer and with well maintained courts A club from Berlin that has a lot to offer and with well maintained courts",
      location: "Berlin",
      priceRange: "100 - 200",
      membersRange: "5-10 members",
      avatar: "assets/images/profile.png",
      courts: [
        "assets/images/hero_platinum.png",
        "assets/images/italy.png",
        "assets/images/bangkok.png",
         "assets/images/hero_platinum.png",
        "assets/images/italy.png",
        "assets/images/bangkok.png",
      ],
    );
  }
}
