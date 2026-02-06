import 'package:crologio/presentation/coach/clubs/club_model.dart';
import 'package:crologio/export.dart';

class ClubDetailController extends GetxController {
  final _log = Logger('ClubDetailController');

  late Rx<ClubUIModel> club;
  final isSending = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeDummyClub();
  }

  /// Initialize with dummy data
  void _initializeDummyClub() {
    club = ClubUIModel(
      id: '',
      title: "Club Details",
      description: "Loading club details...",
      location: "Location",
      houseNumber: '',
      city: '',
      street: '',
      price: "N/A",
      clubLevel: "N/A",
      imageUrl: "assets/images/placeholder.png",
    ).obs;
  }

  /// Set club data from ClubUIModel
  void setClub(ClubUIModel selectedClub) {
    club.value = selectedClub;
  }

  /// Send inquiry to the club
  Future<void> sendInquiry() async {
    try {
      isSending.value = true;
      final clubData = club.value;

      _log.info('ClubDetailController: Sending inquiry to ${clubData.title}');

      await clubApiClient.sendLinkRequest(clubData.id);

      _log.info('ClubDetailController: Inquiry sent successfully');

      ShowCustomToast().showSuccessToast(
        description: 'Inquiry sent to ${clubData.title}',
      );
    } catch (e) {
      _log.severe('ClubDetailController: Failed to send inquiry', e);
      ShowCustomToast().showErrorToast(
        description: 'Failed to send inquiry. Please try again.',
      );
    } finally {
      isSending.value = false;
    }
  }
}
