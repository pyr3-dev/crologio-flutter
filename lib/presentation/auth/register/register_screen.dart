// lib/presentation/register_screen/register_screen.dart

import 'package:crologio/export.dart';
import 'widgets/register_step_1.dart';
import 'widgets/register_step_2.dart';

class RegisterScreen extends GetView<RegisterController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // 🚫 we control back manually
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (controller.currentStep.value == 2) {
          controller.backToUserType(); // ⬅ go to step 1
        } else {
          Get.back(); // ⬅ exit screen
        }
      },
      child: AppBaseScreen(
        scaffoldBackgroundColor: context.themeData.colorScheme.primary,
        resizeToAvoidBottomInset: true,
        child: SingleChildScrollView(
          child: Obx(() {
            if (controller.currentStep.value == 1) {
              return const RegisterStep1();
            } else {
              return const RegisterStep2();
            }
          }),
        ),
      ),
    );
  }
}
