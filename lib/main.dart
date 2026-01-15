
// import 'export.dart';

// void main() async {
//   // Run app with error handling
//   await runZonedGuarded(
//     () async {
//       await AppInitializer.initialize();

//       runApp(const MyApp());
//       // Handle Flutter framework errors
//       FlutterError.onError = (FlutterErrorDetails details) {
//         FlutterError.presentError(details);
//       };

//       // Handle errors outside Flutter framework
//       PlatformDispatcher.instance.onError = (error, stack) {
//         return true;
//       };
//     },
//     (error, stack) {
//       debugPrint(error.toString());
//       debugPrintStack(stackTrace: stack);
//     },
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: const SystemUiOverlayStyle(
//         statusBarColor: CrologioTheme.backgroundColorDark,
//         systemNavigationBarColor: CrologioTheme.backgroundColorDark,
//         statusBarIconBrightness: Brightness.light,
//         statusBarBrightness: Brightness.light,
//         systemNavigationBarIconBrightness: Brightness.light,
//       ),
//       child: GetMaterialApp(
//         title: AppConstants.appName,
//         debugShowCheckedModeBanner: false,
//         theme: CrologioTheme.lightTheme,
//         darkTheme: CrologioTheme.darkTheme,
//         themeMode: ThemeMode.light,
//         initialRoute: AppRoutes.splash,
//         getPages: AppPages.pages,

//         // Global error widget
//         builder: (context, widget) {
//           ErrorWidget.builder = (FlutterErrorDetails details) {
//             return ErrorScreen(details: details);
//           };
//           return widget ?? const SizedBox.shrink();
//         },
//       ),
//     );
//   }
// }



import 'package:crologio/routing/app_pages.dart';
import 'package:crologio/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      // ✅ yaha direct ClubsScreen open hoga
      initialRoute: AppRoutes.club,

      getPages: AppPages.pages,

      // Optional: default transition
      defaultTransition: Transition.noTransition,

      // Optional: agar aap theme use kar rahe ho
      theme: ThemeData(
        useMaterial3: true,
      ),
    );
  }
}
