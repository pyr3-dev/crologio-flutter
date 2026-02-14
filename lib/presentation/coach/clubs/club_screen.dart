import 'package:crologio/presentation/coach/clubs/club_controller.dart';
import 'package:crologio/presentation/coach/clubs/club_model.dart';
import 'package:crologio/export.dart';

class ClubsScreen extends GetView<ClubsController> {
  const ClubsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBaseScreen(
      drawer: const CoachDrawer(),
      appBar: const GlobalAppbar(title: 'Clubs'),
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _HeaderSection(),
          _FilterSection(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return _LoadingState();
              }

              if (controller.errorMessage.value != null) {
                return RefreshIndicator(
                  onRefresh: controller.refreshClubs,
                  child: _ErrorState(
                    message: controller.errorMessage.value!,
                    onRetry: controller.refreshClubs,
                  ),
                );
              }

              final list = controller.filteredClubs;

              if (list.isEmpty) {
                return RefreshIndicator(
                  onRefresh: controller.refreshClubs,
                  child: _EmptyState(),
                );
              }

              return RefreshIndicator(
                onRefresh: controller.refreshClubs,
                child: SafeArea(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (_, i) => Obx(
                      () => _ClubCard(
                        club: list[i],
                        isInquirySending:
                            controller.sendingClubId.value == list[i].id,
                        onDetails: () => controller.openDetails(list[i]),
                        onInquiry: () => controller.sendInquiry(list[i]),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _HeaderSection extends GetView<ClubsController> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: const BoxDecoration(
        color: Color(0xFF1E4B66),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
      ),
      child: Container(
        height: 46,
        decoration: const BoxDecoration(color: Colors.white),
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey),
            Expanded(
              child: CustomTextField(
                onChanged: controller.onSearchChanged,
                hintText: "Search by club name, city, street...",
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClubCard extends StatelessWidget {
  final ClubUIModel club;
  final bool isInquirySending;
  final VoidCallback onDetails;
  final VoidCallback onInquiry;

  const _ClubCard({
    required this.club,
    required this.onDetails,
    required this.isInquirySending,
    required this.onInquiry,
  });

  @override
  Widget build(BuildContext context) {
    const footerColor = Color(0xFF1E4B66);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // top content
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // avatar
                CircleAvatar(
                  radius: 38,
                  backgroundColor: Colors.amber.shade200,
                  child: ClipOval(
                    child: club.imageUrl != null && club.imageUrl!.isNotEmpty
                        ? Image.network(club.imageUrl!, fit: BoxFit.cover)
                        : Image.asset(
                            AssetConstants.placeholderPNG,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                const SizedBox(width: 14),

                // info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        club.title,
                        style: context.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        club.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: Colors.grey.shade500,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(height: 10),

                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: Colors.grey.shade500,
                            ),
                            const SizedBox(width: 5),

                            Expanded(
                              child: Text(
                                club.location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.titleSmall?.copyWith(
                                  color: Colors.grey.shade500,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Row(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.euro,
                                  size: 14,
                                  color: Colors.grey.shade500,
                                ),
                                const SizedBox(width: 5),

                                Text(
                                  club.price,
                                  style: context.textTheme.titleSmall?.copyWith(
                                    color: Colors.grey.shade500,
                                    fontSize: 10,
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
              ],
            ),
          ),

          // footer strip (buttons)
          Container(
            color: footerColor,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _PillButton(
                  text: "Details",
                  color: const Color(0xFF80FFB0),
                  textColor: Colors.black,
                  onTap: onDetails,
                  icon: Icons.info_outline,
                ),
                const SizedBox(width: 10),
                _PillButton(
                  text: isInquirySending ? "Sending" : "Send Inquiry",
                  color: const Color(0xFFFFF176),
                  textColor: Colors.black,
                  onTap: isInquirySending ? null : onInquiry,
                  icon: isInquirySending ? Icons.hourglass_empty : Icons.send,
                  isLoading: isInquirySending,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final Color textColor;
  final VoidCallback? onTap;
  final bool isLoading;

  const _PillButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.textColor,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isLoading ? color.withValues(alpha: 0.6) : color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLoading)
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            else
              Icon(icon, size: 18, color: textColor),
            const SizedBox(width: 8),
            Text(
              text,
              style: context.textTheme.labelLarge?.copyWith(
                color: textColor,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Filter section with club level filters
class _FilterSection extends GetView<ClubsController> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(
          () => Row(
            children: controller.filterOptions
                .map(
                  (filter) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(filter),
                      selected: controller.selectedFilter.value == filter,
                      onSelected: (_) => controller.setFilter(filter),
                      backgroundColor: Colors.grey.shade200,
                      selectedColor: const Color(0xFF1E4B66),
                      checkmarkColor: Colors.white,
                      labelStyle: TextStyle(
                        color: controller.selectedFilter.value == filter
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}

/// Loading state widget
class _LoadingState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularAnimationIndicator(
            size: 50,
            color: CrologioTheme.primaryColor,
          ),
        ],
      ),
    );
  }
}

/// Error state widget
class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
              const SizedBox(height: 16),
              Text(
                'Error Loading Clubs',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E4B66),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Empty state widget
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.groups_outlined,
                size: 64,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                'No Clubs Found',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Try adjusting your filters or search',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
