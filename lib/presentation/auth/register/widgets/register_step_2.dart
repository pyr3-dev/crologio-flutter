import 'package:crologio/export.dart';

class RegisterStep2 extends GetView<RegisterController> {
  const RegisterStep2({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.detailsFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VSpace(AppSizes.s40),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Register to Crologio',
                style: context.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Container(width: 90, height: 3, color: Colors.white),
            ],
          ),
          VSpace(AppSizes.s30),
          Text(
            'Fill out the information:',
            style: context.textTheme.titleMedium?.copyWith(
              color: context.themeData.colorScheme.onPrimary,
              fontWeight: FontWeight.w400,
              fontSize: 22,
            ),
          ),
          VSpace(AppSizes.s30),
          Obx(() {
            final isAssociation =
                controller.selectedUserType.value == 'association';
            return _RegisterForm(
              controller: controller,
              context: context,
              isAssociation: isAssociation,
            );
          }),
        ],
      ),
    );
  }
}

class _RegisterForm extends StatelessWidget {
  final RegisterController controller;
  final BuildContext context;
  final bool isAssociation;

  const _RegisterForm({
    required this.controller,
    required this.context,
    required this.isAssociation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Conditional Fields - Association or Personal
        if (isAssociation) ...[
          _buildTextField(
            label: 'Association Name',
            hintText: 'Association Name',
            controller: controller.associationNameController,
            errorText: 'Association name is required.',
          ),
          VSpace(AppSizes.s20),
          _buildTextField(
            label: 'Association Description',
            hintText: 'Association Description',
            controller: controller.associationDescriptionController,
            maxLines: 3,
            keyboardType: TextInputType.multiline,
            errorText: 'Association description is required.',
          ),
          VSpace(AppSizes.s20),
        ] else ...[
          _buildTextField(
            label: 'First Name',
            hintText: 'First Name',
            controller: controller.firstNameController,
            errorText: 'First name is required.',
          ),
          VSpace(AppSizes.s20),
          _buildTextField(
            label: 'Last Name',
            hintText: 'Last Name',
            controller: controller.lastNameController,
            errorText: 'Last name is required.',
          ),
          VSpace(AppSizes.s20),
        ],

        // Common Fields
        _buildTextField(
          label: 'Email',
          hintText: 'Email',
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
          errorText: 'Valid email is required.',
          validationType: 'email',
        ),
        VSpace(AppSizes.s20),

        _buildTextField(
          label: 'Repeat Email',
          hintText: 'Repeat Email',
          controller: controller.repeatEmailController,
          keyboardType: TextInputType.emailAddress,
          errorText: 'Emails do not match.',
          validationType: 'email_match',
          matchField: controller.emailController,
        ),
        VSpace(AppSizes.s20),

        Obx(
          () => _buildTextField(
            label: 'Password',
            hintText: 'Password',
            controller: controller.passwordController,
            keyboardType: TextInputType.visiblePassword,
            errorText: 'Password is required.',
            obscureText: controller.isPasswordHidden.value,
            onVisibilityToggle: controller.togglePasswordVisibility,
          ),
        ),
        VSpace(AppSizes.s20),

        Obx(
          () => _buildTextField(
            label: 'Repeat Password',
            hintText: 'Repeat Password',
            controller: controller.repeatPasswordController,
            keyboardType: TextInputType.visiblePassword,
            errorText: 'Passwords do not match.',
            validationType: 'password_match',
            matchField: controller.passwordController,
            obscureText: controller.isRepeatPasswordHidden.value,
            onVisibilityToggle: controller.toggleRepeatPasswordVisibility,
          ),
        ),
        VSpace(AppSizes.s30),

        // Register Button
        Center(
          child: Obx(
            () => PrimaryButton(
              width: AppSizes.s200,
              text: 'Sign Up',
              onPressed: controller.register,
              isLoading: controller.isLoading.value,
            ),
          ),
        ),
        VSpace(AppSizes.s20),

        // Back Button
        Center(
          child: TextButton(
            onPressed: controller.backToUserType,
            child: Text(
              'Back',
              style: context.textTheme.titleMedium?.copyWith(
                color: context.themeData.colorScheme.onPrimary,
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.underline,
                decorationColor: context.themeData.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
        VSpace(AppSizes.s20),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    String validationType = 'text',
    String? errorText,
    TextEditingController? matchField,
    bool obscureText = false,
    VoidCallback? onVisibilityToggle,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w400,
            color: context.themeData.colorScheme.onPrimary,
          ),
        ),
        VSpace(AppSizes.s5),
        CustomTextField(
          hintText: hintText,
          editingController: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          maxLines: maxLines,
          validator: FormValidations().validation(
            type: validationType,
            multiValidator: MultiValidator([]),
            isRequired: true,
            errorText: errorText,
            matchField: matchField,
          ),
          suffixIcon: onVisibilityToggle != null
              ? IconButton(
                  icon: Icon(
                    obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: onVisibilityToggle,
                )
              : null,
        ),
      ],
    );
  }
}
