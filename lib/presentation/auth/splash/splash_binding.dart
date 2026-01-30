import 'package:crologio/export.dart';
import 'splash_view_model.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
  }
}
