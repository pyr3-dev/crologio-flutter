import 'package:crologio/export.dart';
import 'widgets/login_form.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get device orientation
    return AppBaseScreen(
      scaffoldBackgroundColor: context.themeData.colorScheme.primary,
      resizeToAvoidBottomInset: true,
      child: SingleChildScrollView(
        child: Form(
          key: controller.loginFormKey,
          child: Column(
            children: [
              // Top logo
              CustomAppLogo(height: AppSizes.s300, width: AppSizes.s300),
              // Form fields
              const LoginFormFields(),
            ],
          ),
        ),
      ),
    );
  }
}
