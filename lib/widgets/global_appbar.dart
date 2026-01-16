import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GlobalAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Color backgroundColor;
  final String title;
  final String avatarPath;
  final int notificationCount;
  final VoidCallback? onMenuTap;

  const GlobalAppbar({
    super.key,
    required this.backgroundColor,
    this.title = "Students",
    this.avatarPath = "assets/images/avatar.png",
    this.notificationCount = 1,
    this.onMenuTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 8,
      title: Row(
        children: [
          const SizedBox(width: 6),
          InkWell(
            // onTap: onMenuTap ?? () => Get.back(),
            child: const Icon(
              Icons.menu_rounded,
              size: 30,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(avatarPath),
              ),
              if (notificationCount > 0)
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: Container(
                    height: 18,
                    width: 18,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "$notificationCount",
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
        ],
      ),
    );
  }
}
