import 'package:crologio/presentation/coach/club_detail/club_detail_binding.dart';
import 'package:crologio/presentation/coach/club_detail/club_detail_screen.dart';
import 'package:crologio/presentation/coach/clubs/club_model.dart';

import 'package:crologio/export.dart';

class ClubsController extends GetxController {
  final _log = Logger('ClubsController');

  // State
  final RxList<ClubUIModel> clubs = <ClubUIModel>[].obs;
  final RxString search = ''.obs;
  final RxString selectedFilter = 'All'.obs;
  final isLoading = false.obs;
  final sendingClubId = Rx<String?>(null);
  final errorMessage = Rx<String?>(null);

  // Filter options
  final List<String> filterOptions = [
    'All',
    'Professional',
    'Semi-Pro',
    'Amateur',
  ];

  @override
  void onInit() {
    super.onInit();
    _loadAllClubs();
  }

  /// Fetch all clubs from API
  Future<void> _loadAllClubs() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;

      _log.info('ClubsController: Fetching all clubs');

      final clubResponses = await clubApiClient.fetchAllClubs();

      _log.info('ClubsController: ${clubResponses.length} clubs fetched');

      clubs.assignAll(
        clubResponses
            .map((clubResponse) => ClubUIModel.fromClubResponse(clubResponse))
            .toList(),
      );
    } catch (e) {
      _log.severe('ClubsController: Failed to fetch clubs', e);
      errorMessage.value = 'Failed to load clubs. Please try again.';
      ShowCustomToast().showErrorToast(description: errorMessage.value!);
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresh clubs list
  Future<void> refreshClubs() async {
    await _loadAllClubs();
  }

  /// Handle search input
  void onSearchChanged(String value) {
    search.value = value;
  }

  /// Change filter
  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  void openDetails(ClubUIModel club) async {
    ClubDetailBinding().dependencies();

    await Get.bottomSheet(
      ClubDetailScreen(club: club),
      isScrollControlled: true,
    );
  }

  /// Get filtered and searched clubs
  List<ClubUIModel> get filteredClubs {
    final searchQuery = search.value.trim().toLowerCase();

    var result = clubs.where((club) {
      // Apply filter will come here
      // Apply search (by name, city, street)
      if (searchQuery.isNotEmpty) {
        return club.title.toLowerCase().contains(searchQuery) ||
            club.city.toLowerCase().contains(searchQuery) ||
            club.street.toLowerCase().contains(searchQuery);
      }

      return true;
    }).toList();

    return result;
  }

  /// Send inquiry to a club
  Future<void> sendInquiry(ClubUIModel club) async {
    try {
      sendingClubId.value = club.id;
      _log.info('ClubsController: Sending inquiry to ${club.title}');

      await clubApiClient.sendLinkRequest(club.id);

      _log.info('ClubsController: Inquiry sent successfully');

      ShowCustomToast().showSuccessToast(
        description: 'Inquiry sent to ${club.title}',
      );
    } catch (e) {
      _log.severe('ClubsController: Failed to send inquiry', e);
      ShowCustomToast().showErrorToast(
        description: 'Failed to send inquiry. Please try again.',
      );
    } finally {
      sendingClubId.value = null;
    }
  }
}
