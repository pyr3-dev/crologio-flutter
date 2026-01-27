import 'package:crologio/presentation/coach/coach_dashboard/widget/base_sessions_sheet.dart';

import '../../../../export.dart';

class MonthSessionsSheet extends StatelessWidget {
  const MonthSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoachDashboardController>();

    return BaseSessionsSheet(
      title: 'Monthly Sessions',
      icon: Icons.calendar_month,
      getSchedules: () {
        final now = DateTime.now();
        return controller.schedules
            .where(
              (schedule) =>
                  schedule.scheduledAt.month == now.month &&
                  schedule.scheduledAt.year == now.year,
            )
            .toList()
          ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
      },
      emptyMessage: 'No Sessions This Month',
      emptyDescription: 'No sessions scheduled for this month',
    );
  }
}
