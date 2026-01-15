import 'package:crologio/presentation/club_detail_screen/club_detail_binding.dart';
import 'package:crologio/presentation/club_detail_screen/club_detail_screen.dart';
import 'package:crologio/presentation/club_screen/club_binding.dart';
import 'package:crologio/presentation/club_screen/club_screen.dart';
import 'package:crologio/presentation/coach/coach_calendar/coach_calendar_binding.dart';
import 'package:crologio/presentation/invoice_screen/invoice_binding.dart';
import 'package:crologio/presentation/invoice_screen/invoice_screen.dart';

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

    GetPage(
      name: AppRoutes.club,
      transition: Transition.noTransition,
      page: () => const ClubsScreen(),
      binding: ClubBinding(), // Binding for DashboardViewModel
    ),
    GetPage(
      name: AppRoutes.clubDetail,
      transition: Transition.noTransition,
      page: () => const ClubDetailScreen(),
      binding: ClubDetailBinding(), // Binding for DashboardViewModel
    ),
    GetPage(
      name: AppRoutes.invoice,
      transition: Transition.noTransition,
      page: () => const InvoiceScreen(),
      binding: InvoiceBinding(), // Binding for DashboardViewModel
    ),
  ];
}
