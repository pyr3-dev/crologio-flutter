import 'package:crologio/export.dart';
import 'package:crologio/presentation/coach/notifications/notification_controller.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationController>(() => NotificationController());
  }
}
