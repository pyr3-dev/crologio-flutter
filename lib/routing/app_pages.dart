

import 'package:crologio/presentation/coach/coach_calendar/coach_calendar_binding.dart';

import '../export.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.signIn,
      transition: Transition.noTransition,
      page: () => const LoginScreen(),
      binding: LoginBinding(), // Binding for LoginViewModel
    ),
    GetPage(
      name: AppRoutes.register,
      transition: Transition.noTransition,
      page: () => const RegisterScreen(),
      binding: RegisterBinding(),
    ),

    GetPage(
      name: AppRoutes.dashboard,
      transition: Transition.noTransition,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(), // Binding for DashboardViewModel
    ),
    GetPage(
      name: AppRoutes.coachDashboard,
      transition: Transition.noTransition,
      page: () => const CoachDashboardScreen(),
      binding: CoachDashboardBinding(), // Binding for DashboardViewModel
    ),
    GetPage(
      name: AppRoutes.coachCalendar,
      transition: Transition.noTransition,
      page: () => const CoachCalendarScreen(),
      binding: CoachCalendarBinding(), // Binding for DashboardViewModel
    ),
  ];
}
