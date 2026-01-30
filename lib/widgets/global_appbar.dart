import 'package:crologio/export.dart';

class GlobalAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Color backgroundColor;
  final String title;
  final String avatarPath;
  final int notificationCount;
  final VoidCallback? onMenuTap;
  final VoidCallback? onAvatarTap;

  const GlobalAppbar({
    super.key,
    this.backgroundColor = const Color(0xFF1F4D6A),
    this.title = '',
    this.avatarPath = 'assets/images/person.png',
    this.notificationCount = 1,
    this.onMenuTap,
    this.onAvatarTap,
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
            onTap: onMenuTap ?? () => Scaffold.of(context).openDrawer(),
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
          GestureDetector(
            onTapDown: (details) {
              if (onAvatarTap != null) {
                onAvatarTap!();
              } else {
                _openProfileMenu(details.globalPosition);
              }
            },
            child: Stack(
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
                        '$notificationCount',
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
          ),
          const SizedBox(width: 14),
        ],
      ),
    );
  }

  void _openProfileMenu(Offset tapPosition) {
    showMenu<String>(
      context: Get.context!,
      position: RelativeRect.fromLTRB(tapPosition.dx, tapPosition.dy, 16, 0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r12),
      ),
      items: <PopupMenuEntry<String>>[
        _profileMenuItem(
          icon: Icons.notifications,
          text: 'Notifications',
          badge: notificationCount,
          value: 'notifications',
        ),
        _profileMenuItem(
          icon: Icons.mail,
          text: 'Messages',
          badge: 0,
          value: 'messages',
        ),
        const PopupMenuDivider(),
        _profileMenuItem(icon: Icons.person, text: 'Profile', value: 'profile'),
        _profileMenuItem(
          icon: Icons.receipt_long,
          text: 'Invoices',
          value: 'invoices',
        ),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, color: CrologioTheme.errorColor),
              SizedBox(width: Insets.i12),
              Text('Logout', style: TextStyle(color: CrologioTheme.errorColor)),
            ],
          ),
        ),
      ],
    ).then(_handleMenuAction);
  }

  static PopupMenuItem<String> _profileMenuItem({
    required IconData icon,
    required String text,
    required String value,
    int? badge,
  }) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(icon, color: CrologioTheme.onSurfaceColor),
              if (badge != null && badge > 0)
                Positioned(
                  right: -6,
                  top: -6,
                  child: Container(
                    padding: EdgeInsets.all(Insets.i4),
                    decoration: BoxDecoration(
                      color: CrologioTheme.errorColor,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      badge.toString(),
                      style: CrologioTheme.labelSmall.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: Insets.i12),
          Text(text),
        ],
      ),
    );
  }

  static void _handleMenuAction(dynamic value) {
    switch (value) {
      case 'notifications':
        break;
      case 'messages':
        break;
      case 'profile':
        break;
      case 'invoices':
        break;
      case 'logout':
        authApiClient.logout();
        break;
    }
  }
}
