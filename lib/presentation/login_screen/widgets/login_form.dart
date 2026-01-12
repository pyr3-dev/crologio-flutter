import '../../../export.dart';

/// Bottom form section with email/password fields, buttons and links.
class LoginFormFields extends GetView<LoginController> {
  const LoginFormFields({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Email",
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w400,
            color: context.themeData.colorScheme.onPrimary,
          ),
        ),
        VSpace(AppSizes.s5),

        /// Email Input
        CustomTextField(
          hintText: "Email",
          validator: FormValidations().validation(
            type: 'email',
            multiValidator: MultiValidator([]),
            isRequired: true,
            errorText: "Email is required.",
          ),
          editingController: controller.emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        VSpace(AppSizes.s20),

        /// Password Input with visibility toggle
        Text(
          "Password",
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w400,
            color: context.themeData.colorScheme.onPrimary,
          ),
        ),
        VSpace(AppSizes.s5),
        Obx(
          () => CustomTextField(
            hintText: "Password",
            obscureText: controller.isPasswordHidden.value,
            validator: FormValidations().validation(
              type: '',
              multiValidator: MultiValidator([]),
              isRequired: true,
              errorText: "Password is required.",
            ),
            editingController: controller.passwordController,
            keyboardType: TextInputType.visiblePassword,
            suffixIcon: IconButton(
              icon: Icon(
                controller.isPasswordHidden.value
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
              onPressed: controller.togglePasswordVisibility,
            ),
            onFieldSubmitted: (p0) {
              if (controller.loginFormKey.currentState!.validate()) {
                controller.login();
              }
            },
          ),
        ),
        VSpace(AppSizes.s30),

        /// Login button with loading state
        Center(
          child: Obx(
            () => PrimaryButton(
              width: AppSizes.s200,
              text: 'Login',
              onPressed: () {
                if (controller.loginFormKey.currentState!.validate()) {
                  controller.login();
                }
              },
              isLoading: controller.isLoading.value,
            ),
          ),
        ),
        VSpace(AppSizes.s20),

        /// Forgot password link
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  ShowCustomToast().showSuccessToast(
                    description: "Coming soon",
                  );
                },
                child: Text(
                  'Forgot Password?',
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: context.themeData.colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
            VSpace(AppSizes.s10),
            Expanded(
              child: TextButton(
                onPressed: () {
                  ShowCustomToast().showSuccessToast(
                    description: "Coming soon",
                  );
                },
                child: Text(
                  'Sign Up',
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: context.themeData.colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
        VSpace(AppSizes.s20),
      ],
    );
  }
}
