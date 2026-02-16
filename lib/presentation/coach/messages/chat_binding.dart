import 'package:crologio/export.dart';
import 'package:crologio/presentation/coach/messages/chat_controller.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChatController>(() => ChatController());
  }
}
