import 'package:crologio/presentation/coach/coach_dashboard/widget/base_sessions_sheet.dart';

import '../../../../export.dart';

class TodaysSessionsSheet extends GetView<CoachDashboardController> {
  const TodaysSessionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseSessionsSheet(
      title: "Today's Sessions",
      icon: Icons.today,
      getSchedules: () {
        final today = DateTime.now();
        return controller.getSchedulesForDate(today);
      },
      emptyMessage: 'No Sessions Today',
      emptyDescription: 'There are no sessions scheduled for today',
    );
  }
}
