import '../../export.dart';

abstract class AppRoutes {
  static const String splash = '/'; // Splash screen is the initial route
  // Auth Module (Proxy Access)
  static const String signIn = AppRoutesAuthModule.signIn;
  static const String dashboard = AppRoutesAuthModule.dashboard;
}
