import 'package:crologio/export.dart';
import 'package:crologio/presentation/coach/messages/message_controller.dart';

class MessageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessageController>(() => MessageController());
  }
}
