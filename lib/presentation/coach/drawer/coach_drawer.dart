import 'package:crologio/export.dart';

class CoachDrawer extends GetView<CoachDashboardController> {
  const CoachDrawer({super.key});

  static const Color drawerBg = Color(0xFF0F4C66);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: drawerBg,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerItem(
                    icon: Icons.home,
                    title: 'Dashboard',
                    onTap: () {
                      Get.toNamed(AppRoutes.coachDashboard);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.group,
                    title: 'Students',
                    onTap: () {
                      Get.toNamed(AppRoutes.coachStudents);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.calendar_month,
                    title: 'Calendar',
                    onTap: () {
                      Get.toNamed(AppRoutes.coachCalendar);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.hub,
                    title: 'Clubs',
                    onTap: () {
                      Get.toNamed(AppRoutes.clubs);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.chat_bubble_outline,
                    title: 'Messages',
                    onTap: () {
                      Get.toNamed(AppRoutes.messages);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.receipt_long,
                    title: 'Invoices',
                    onTap: () {
                      Get.toNamed(AppRoutes.invoices);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.qr_code,
                    title: 'QR Code',
                    onTap: () {
                      Get.toNamed(AppRoutes.qrCode);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.sports_tennis,
                    title: 'Book a Court',
                    onTap: () {
                      Get.toNamed(AppRoutes.courtBooking);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.star,
                    title: 'Club\nMembership',
                    onTap: () {
                      Get.toNamed(AppRoutes.clubMemberShip);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: const [
          Icon(Icons.menu, color: Colors.white, size: 28),
          SizedBox(width: 12),
          Text(
            AppConstants.appName,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: () {
        Get.back(); // close drawer
        onTap();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 26),
            const SizedBox(width: 20),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
