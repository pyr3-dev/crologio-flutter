import 'package:crologio_ui_library/crologio_ui_library.dart';

class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const Responsive({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  // This size work fine on my design, maybe you need some customization depends on your design

  // This isMobile, isTablet, isDesktop help us later
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 768;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    // If our width is more than 1100 then we consider it a desktop
    if (size.width >= 768) {
      return desktop;
    }
    // // If width it less then 1100 and more then 850 we consider it as tablet
    // else if (size.width >= 850 && tablet != null) {
    //   return tablet!;
    // }
    // Or less then that we called it mobile
    else {
      return mobile;
    }
  }

  static double get logicalWidth =>
      (WidgetsBinding.instance.platformDispatcher.views.first.physicalSize /
              WidgetsBinding
                  .instance
                  .platformDispatcher
                  .views
                  .first
                  .devicePixelRatio)
          .width;
  static double get logicalHeight =>
      (WidgetsBinding.instance.platformDispatcher.views.first.physicalSize /
              WidgetsBinding
                  .instance
                  .platformDispatcher
                  .views
                  .first
                  .devicePixelRatio)
          .height;

  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  static bool get isSm => logicalWidth < 850;
  static bool get isMd => logicalWidth < 1100 && logicalWidth >= 850;
  static bool get isLg => logicalWidth >= 1100;

  /// Returns a responsive width based on the screen size.
  ///
  /// - On desktop, the width is half of the screen width.
  /// - On landscape, the width is 2/3 of the screen width.
  /// - On portrait, the width is the full screen width.
  static double getResponsiveWidth(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return context.sizeWidth / AppSizes.s2;
    } else if (Responsive.isLandscape(context)) {
      return context.sizeWidth / AppSizes.s1_5;
    } else {
      return double.infinity;
    }
  }
}
