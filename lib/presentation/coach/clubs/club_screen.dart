import 'package:crologio/presentation/coach/clubs/club_controller.dart';
import 'package:crologio/presentation/coach/clubs/club_model.dart';

import 'package:crologio/export.dart';

class ClubsScreen extends GetView<ClubsController> {
  const ClubsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBaseScreen(
      drawer: const CoachDrawer(),
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _HeaderSection(),

          Expanded(
            child: Obx(() {
              final list = controller.filteredClubs;

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (_, i) => _ClubCard(
                  club: list[i],
                  onDetails: () => controller.openDetails(list[i]),
                  onConnect: () => controller.connect(list[i]),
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
    final headerColor = const Color(0xFF1E4B66);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: MediaQuery.of(context).padding.top + 8,
        bottom: 16,
      ),
      decoration: BoxDecoration(
        color: headerColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
      ),
      child: Column(
        children: [
          // top bar
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => Scaffold.of(context).openDrawer(),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 14),
              Text(
                "Clubs",
                style: context.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),

              // profile avatar + badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: 23,

                    child: const Icon(Icons.person_add_alt_1),
                  ),
                  Positioned(
                    right: -3,
                    bottom: -3,
                    child: Container(
                      height: 20,
                      width: 20,
                      // padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        "1",
                        textAlign: TextAlign.center,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // search bar
          Container(
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              // borderRadius: BorderRadius.circular(5),
            ),
            margin: EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.grey),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    onChanged: controller.onSearchChanged,
                    decoration: const InputDecoration(
                      hintText: "Search clubs...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ClubCard extends StatelessWidget {
  final ClubUIModel club;
  final VoidCallback onDetails;
  final VoidCallback onConnect;

  const _ClubCard({
    required this.club,
    required this.onDetails,
    required this.onConnect,
  });

  @override
  Widget build(BuildContext context) {
    const footerColor = Color(0xFF1E4B66);

    return Container(
      // margin: EdgeInsets.,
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
                  child: Image.asset(
                    "assets/images/person.png",
                    height: 100,
                    width: 100,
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
                            Image.asset(
                              "assets/images/Map.png",
                              height: 14,
                              width: 14,
                            ),
                            const SizedBox(width: 5),

                            Text(
                              "Berlin",
                              style: context.textTheme.titleSmall?.copyWith(
                                color: Colors.grey.shade500,
                                fontSize: 10,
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
                                Image.asset(
                                  "assets/images/Euro.png",
                                  height: 14,
                                  width: 14,
                                ),
                                const SizedBox(width: 5),

                                Text(
                                  "100 - 200",
                                  style: context.textTheme.titleSmall?.copyWith(
                                    color: Colors.grey.shade500,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 8),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Euro.png",
                                  height: 14,
                                  width: 14,
                                ),
                                const SizedBox(width: 5),

                                Text(
                                  "5 - 10 members",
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

                      // Wrap(
                      //   spacing: 14,
                      //   runSpacing: 8,
                      //   children: [
                      //     _MetaChip(
                      //      icon: "assets/images/Map.png",
                      //       text: club.location,
                      //     ),
                      //     _MetaChip(
                      //       icon: Icons.groups_2_outlined,
                      //       text: club.members,
                      //     ),
                      //     _MetaChip(
                      //       icon: Icons.payments_outlined,
                      //       text: club.fees,
                      //     ),
                      //   ],
                      // ),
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
                  // icon: Icons.info_outline,
                  color: const Color(0xFF80FFB0),
                  textColor: Colors.black,
                  onTap: onDetails,
                  imagePath: "assets/images/Info.png",
                ),
                const SizedBox(width: 10),
                _PillButton(
                  text: "Connect",
                  color: const Color(0xFFFFF176),
                  textColor: Colors.black,
                  onTap: onConnect,
                  imagePath: 'assets/images/Connected.png',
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
  final String imagePath;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;

  const _PillButton({
    required this.text,
    required this.imagePath,
    required this.color,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              imagePath, // ✅ pass string path
              height: 16,
              width: 16,
              color: textColor, // optional (remove if not needed)
            ),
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
