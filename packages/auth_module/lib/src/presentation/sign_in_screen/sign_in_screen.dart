import 'package:crologio_ui_library/crologio_ui_library.dart';

import 'sign_in_viewmodel.dart';
import 'widgets/sign_in_form.dart';

class SignInScreen extends GetView<SignInViewModel> {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get device orientation
    return AppBaseScreen(
      padding: EdgeInsets.symmetric(horizontal: Insets.i50),
      scaffoldBackgroundColor: context.themeData.colorScheme.primary,
      resizeToAvoidBottomInset: true,
      child: SingleChildScrollView(
        child: Form(
          key: controller.loginFormKey,
          child: Column(
            children: [
              // Top logo + welcome
              CustomAppLogo(height: AppSizes.s300, width: AppSizes.s300),
              // Form fields + actions
              SignInFormFields(),
            ],
          ),
        ),
      ),
    );
  }
}
