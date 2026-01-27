import 'package:crologio/presentation/coach/coach_dashboard/widget/base_sessions_sheet.dart';

import '../../../../export.dart';

class UpcomingSessionsSheet extends StatelessWidget {
  const UpcomingSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoachDashboardController>();

    return BaseSessionsSheet(
      title: 'Upcoming Sessions',
      icon: Icons.upcoming,
      getSchedules: () {
        final now = DateTime.now();
        final weekStart = now.subtract(Duration(days: now.weekday - 1));
        final weekEnd = weekStart.add(const Duration(days: 6));

        return controller.schedules
            .where(
              (schedule) =>
                  schedule.scheduledAt.isAfter(now) &&
                  schedule.scheduledAt.isAfter(weekStart) &&
                  schedule.scheduledAt.isBefore(
                    weekEnd.add(const Duration(days: 1)),
                  ),
            )
            .toList()
          ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
      },
      emptyMessage: 'No Upcoming Sessions',
      emptyDescription: 'No sessions scheduled for this week',
    );
  }
}
