import '../../../export.dart';

class CoachDashboardController extends GetxController {
  final notificationCount = 1.obs;

  final studentsCount = '0'.obs;
  final todaySessions = '0'.obs;
  final weekSessions = '0'.obs;
  final monthHours = '0'.obs;

  final monthIncome = '€0'.obs;
  final weekIncome = '€0'.obs;

  final paidInvoices = '0'.obs;
  final unpaidInvoices = '0'.obs;

  final formattedDate = 'Montag, Dezember 15, 2025'.obs;

  final timeSlots = <TimeSlot>[
    TimeSlot(time: '7:00'),
    TimeSlot(time: '8:00'),
    TimeSlot(time: '9:00'),
    TimeSlot(time: '10:00'),
    TimeSlot(time: '11:00'),
    TimeSlot(time: '12:00'),
    TimeSlot(time: '13:00'),
    TimeSlot(time: '14:00'),
    TimeSlot(time: '15:00'),
    TimeSlot(time: '16:00'),
    TimeSlot(time: '17:00'),
    TimeSlot(time: '18:00'),
    TimeSlot(time: '19:00'),
    TimeSlot(time: '20:00'),
    TimeSlot(time: '21:00'),
    TimeSlot(time: '22:00'),
  ].obs;

  void selectSlot(int index) {
    for (var slot in timeSlots) {
      slot.isSelected.value = false;
    }
    timeSlots[index].isSelected.value = true;
  }

  void openDrawer() {}
  void openProfile() {}
  void extendTime() {}
  void addSession() {}
  void previousDay() {}
  void nextDay() {}

  void openProfileMenu(Offset tapPosition) {
    showMenu<String>(
      context: Get.context!,
      position: RelativeRect.fromLTRB(tapPosition.dx, tapPosition.dy, 16, 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      items: <PopupMenuEntry<String>>[
        menuItem(
          icon: Icons.notifications,
          text: 'Notifications',
          badge: 1,
          value: 'notifications',
        ),
        menuItem(
          icon: Icons.mail,
          text: 'Messages',
          badge: 2,
          value: 'messages',
        ),
        const PopupMenuDivider(),
        menuItem(icon: Icons.person, text: 'Profile', value: 'profile'),
        menuItem(icon: Icons.receipt_long, text: 'Invoices', value: 'invoices'),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: const [
              Icon(Icons.logout, color: Colors.red),
              SizedBox(width: 12),
              Text('Logout', style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ],
    ).then(_handleMenuAction);
  }

  void _handleMenuAction(dynamic value) {
    switch (value) {
      case 'notifications':
        // Get.toNamed(Routes.notifications);
        break;
      case 'messages':
        // Get.toNamed(Routes.messages);
        break;
      case 'profile':
        // Get.toNamed(Routes.profile);
        break;
      case 'invoices':
        // Get.toNamed(Routes.invoices);
        break;
      case 'logout':
        logout();
        break;
    }
  }

  void logout() {
    // AuthService.logout();
    // Get.offAllNamed(Routes.login);
  }
}

class TimeSlot {
  final String time;
  final RxBool isSelected = false.obs;

  TimeSlot({required this.time});
}
