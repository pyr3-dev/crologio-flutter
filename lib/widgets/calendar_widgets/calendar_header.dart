import '../../export.dart';

class CalendarHeader extends GetView<CoachCalendarController> {
  const CalendarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF0F4C66),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              InkWell(
                onTap: Scaffold.of(context).openDrawer,
                child: const Icon(Icons.menu, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Obx(
                () => Text(
                  _title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.tune, color: Colors.white),
            ],
          ),
          const SizedBox(height: 20),

          /// VIEW SWITCH
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _button(
                'Day',
                controller.switchToDay,
                controller.viewType.value == CalendarViewType.day,
              ),
              _button(
                'Week',
                controller.switchToWeek,
                controller.viewType.value == CalendarViewType.week,
              ),
              _button(
                'Month',
                controller.switchToMonth,
                controller.viewType.value == CalendarViewType.month,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String get _title {
    switch (controller.viewType.value) {
      case CalendarViewType.day:
        return 'Day View';
      case CalendarViewType.week:
        return 'Week View';
      case CalendarViewType.month:
        return 'Month View';
    }
  }

  Widget _button(String text, VoidCallback onTap, bool active) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: active ? const Color(0xFF0F4C66) : Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

/* import '../../export.dart';

class CalendarHeader extends GetView<CoachCalendarController> {
  const CalendarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF0F4C66),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP ROW (TITLE + FILTER)
          Row(
            children: [
              const Icon(Icons.menu, color: Colors.white),
              const SizedBox(width: 12),

              /// 🔥 DYNAMIC VIEW TITLE
              Obx(
                () => Text(
                  controller.viewTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Spacer(),
              const Icon(Icons.tune, color: Colors.white),
            ],
          ),

          const SizedBox(height: 20),

          /// DATE NAVIGATION
          Row(
            children: [
              IconButton(
                onPressed: controller.previous,
                icon: const Icon(Icons.chevron_left, color: Colors.white),
              ),
              Expanded(
                child: Center(
                  child: Obx(
                    () => Text(
                      controller.headerTitle,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: controller.next,
                icon: const Icon(Icons.chevron_right, color: Colors.white),
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// VIEW SWITCH (DAY | WEEK | MONTH)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _viewButton(
                label: 'Day',
                isActive: controller.view.value == CalendarView.day,
                onTap: controller.switchToDay,
              ),
              _viewButton(
                label: 'Week',
                isActive: controller.view.value == CalendarView.week,
                onTap: controller.switchToWeek,
              ),
              _viewButton(
                label: 'Month',
                isActive: controller.view.value == CalendarView.month,
                onTap: controller.switchToMonth,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _viewButton({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isActive ? const Color(0xFF0F4C66) : Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}


 */
