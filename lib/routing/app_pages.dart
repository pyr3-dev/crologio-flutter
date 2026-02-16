// Auth imports
import 'package:crologio/presentation/auth/login/login_binding.dart';
import 'package:crologio/presentation/auth/login/login_screen.dart';
import 'package:crologio/presentation/auth/register/register_binding.dart';
import 'package:crologio/presentation/auth/register/register_screen.dart';
import 'package:crologio/presentation/auth/splash/splash_binding.dart';
import 'package:crologio/presentation/auth/splash/splash_screen.dart';
import 'package:crologio/presentation/coach/club_membership/club_membership_binding.dart';
import 'package:crologio/presentation/coach/club_membership/club_membership_screen.dart';

// Coach imports
import 'package:crologio/presentation/coach/dashboard/coach_dashboard_binding.dart';
import 'package:crologio/presentation/coach/dashboard/coach_dashboard_screen.dart';
import 'package:crologio/presentation/coach/calendar/coach_calendar_binding.dart';
import 'package:crologio/presentation/coach/calendar/coach_calendar_screen.dart';
import 'package:crologio/presentation/coach/students/coach_students_binding.dart';
import 'package:crologio/presentation/coach/students/coach_students_screen.dart';
import 'package:crologio/presentation/coach/clubs/club_binding.dart';
import 'package:crologio/presentation/coach/clubs/club_screen.dart';
import 'package:crologio/presentation/coach/club_detail/club_detail_binding.dart';
import 'package:crologio/presentation/coach/club_detail/club_detail_screen.dart';
import 'package:crologio/presentation/coach/invoices/invoice_binding.dart';
import 'package:crologio/presentation/coach/invoices/invoice_screen.dart';
import 'package:crologio/presentation/coach/invoice_detail/invoice_detail_binding.dart';
import 'package:crologio/presentation/coach/invoice_detail/invoice_detail_screen.dart';
import 'package:crologio/presentation/coach/qr_code/qr_code_binding.dart';
import 'package:crologio/presentation/coach/qr_code/qr_code_screen.dart';
import 'package:crologio/presentation/coach/court_booking/court_book_binding.dart';
import 'package:crologio/presentation/coach/court_booking/court_book_screen.dart';
import 'package:crologio/presentation/coach/notifications/notification_binding.dart';
import 'package:crologio/presentation/coach/notifications/notification_screen.dart';
import 'package:crologio/presentation/coach/messages/message_binding.dart';
import 'package:crologio/presentation/coach/messages/message_screen.dart';
import 'package:crologio/presentation/coach/messages/chat_binding.dart';
import 'package:crologio/presentation/coach/messages/chat_screen.dart';

// Shared imports
import 'package:crologio/presentation/student/dashboard/student_dashboard_binding.dart';
import 'package:crologio/presentation/student/dashboard/student_dashboard_screen.dart';
import 'package:crologio/presentation/student/settings/setting_binding.dart';
import 'package:crologio/presentation/student/settings/setting_screen.dart';

import 'package:crologio/routing/app_routes.dart';
import 'package:get/get.dart';

class AppPages {
  static final pages = [
    // Auth pages
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.signIn,
      transition: Transition.noTransition,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      transition: Transition.noTransition,
      page: () => const RegisterScreen(),
      binding: RegisterBinding(),
    ),

    // Coach pages
    GetPage(
      name: AppRoutes.coachDashboard,
      transition: Transition.noTransition,
      page: () => const CoachDashboardScreen(),
      binding: CoachDashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.coachCalendar,
      transition: Transition.noTransition,
      page: () => const CoachCalendarScreen(),
      binding: CoachCalendarBinding(),
    ),
    GetPage(
      name: AppRoutes.coachStudents,
      transition: Transition.noTransition,
      page: () => CoachStudentsScreen(),
      binding: CoachStudentsBinding(),
    ),
    GetPage(
      name: AppRoutes.clubs,
      transition: Transition.noTransition,
      page: () => const ClubsScreen(),
      binding: ClubBinding(),
    ),
    GetPage(
      name: AppRoutes.clubDetail,
      transition: Transition.noTransition,
      page: () => const ClubDetailScreen(),
      binding: ClubDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.invoices,
      transition: Transition.noTransition,
      page: () => InvoiceScreen(),
      binding: InvoiceBinding(),
    ),
    GetPage(
      name: AppRoutes.invoiceDetail,
      transition: Transition.noTransition,
      page: () => InvoiceDetailScreen(),
      binding: InvoiceDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.qrCode,
      transition: Transition.noTransition,
      page: () => const QrCodeScreen(),
      binding: QrCodeBinding(),
    ),
    GetPage(
      name: AppRoutes.courtBooking,
      transition: Transition.noTransition,
      page: () => const CourtBookScreen(),
      binding: CourtBookBinding(),
    ),
    GetPage(
      name: AppRoutes.clubMemberShip,
      transition: Transition.noTransition,
      page: () => const ClubMembershipScreen(),
      binding: ClubMembershipBinding(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      transition: Transition.noTransition,
      page: () => const NotificationScreen(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: AppRoutes.messages,
      transition: Transition.noTransition,
      page: () => const MessageScreen(),
      binding: MessageBinding(),
    ),
    GetPage(
      name: AppRoutes.chat,
      transition: Transition.rightToLeft,
      page: () => const ChatScreen(),
      binding: ChatBinding(),
    ),

    // Student pages
    GetPage(
      name: AppRoutes.studentDashboard,
      transition: Transition.noTransition,
      page: () => StudentDashboardScreen(),
      binding: StudentDashboardBinding(),
    ),

    GetPage(
      name: AppRoutes.studentSettings,
      transition: Transition.noTransition,
      page: () => SettingScreen(),
      binding: SettingBinding(),
    ),
  ];
}
