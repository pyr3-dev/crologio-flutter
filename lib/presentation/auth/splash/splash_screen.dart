import 'package:crologio/presentation/auth/splash/splash_view_model.dart';

import 'package:crologio/export.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          color: context.theme.colorScheme.primary,
          height: context.sizeHeight,
          width: context.sizeWidth,
          child: Center(child: CustomAppLogo()),
        ),
      ),
    );
  }
}
