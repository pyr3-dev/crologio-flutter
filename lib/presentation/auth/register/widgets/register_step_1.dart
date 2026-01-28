// lib/presentation/register_screen/widgets/register_step_1.dart
import 'package:crologio/export.dart';

class RegisterStep1 extends GetView<RegisterController> {
  const RegisterStep1({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // Added to prevent overflow on small screens
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          VSpace(AppSizes.s40),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Register to Crologio',
                style: context.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Container(width: 90, height: 3, color: Colors.white),
            ],
          ),
          VSpace(AppSizes.s30),
          Text(
            'Please select the type of user:',
            style: context.textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          VSpace(AppSizes.s25),

          // User Type Cards
          Obx(
            () => _UserTypeCard(
              title: 'Trainer',
              description: 'Manage students,\nbookings and invoices',
              color: const Color(0xFFFFF951),
              onTap: () => controller.selectUserType('coach'),
              isSelected: controller.selectedUserType.value == 'coach',
            ),
          ),
          VSpace(AppSizes.s20),

          Obx(
            () => _UserTypeCard(
              title: 'Student',
              description: 'Join clubs, book courts\nand play with friends',
              color: const Color(0xFF6D6D65),
              fontColor: Colors.white,
              onTap: () => controller.selectUserType('student'),
              isSelected: controller.selectedUserType.value == 'student',
            ),
          ),
          VSpace(AppSizes.s20),

          Obx(
            () => _UserTypeCard(
              title: 'Club',
              description: 'Manage club, invoices and\ncourt bookings',
              color: const Color(0xFF79FFBC),
              onTap: () => controller.selectUserType('association'),
              isSelected: controller.selectedUserType.value == 'association',
            ),
          ),

          VSpace(AppSizes.s40),
          // Proceed Button
          Center(
            child: Obx(
              () => PrimaryButton(
                width: AppSizes.s200,

                text: 'Next',

                onPressed: controller.selectedUserType.value != null
                    ? controller.proceedToDetails
                    : null,

                isLoading: false,
              ),
            ),
          ),

          VSpace(AppSizes.s20),
          // Footer Link
          Center(
            child: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Already have an account?',
                style: context.textTheme.bodyLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.white,
                ),
              ),
            ),
          ),
          VSpace(AppSizes.s20),
        ],
      ),
    );
  }
}

class _UserTypeCard extends StatelessWidget {
  final String title;
  final String description;
  final Color color;
  final Color? fontColor;
  final VoidCallback onTap;
  final bool isSelected;

  const _UserTypeCard({
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
    required this.isSelected,
    this.fontColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none, // Allows the button to overflow
        children: [
          // Main Background Card
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            height: 140, // Height adjusted to match the visual aspect ratio
            padding: const EdgeInsets.fromLTRB(25, 25, 25, 10),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
              border: isSelected
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: fontColor ?? Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: context.textTheme.headlineLarge?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: fontColor ?? Colors.black,
                  ),
                ),
              ],
            ),
          ),

          // The "As [Role]" Button positioned at bottom right
          Positioned(
            bottom: 15, // Adjust this to match the Figma overlap
            right: 0,
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                  // Rounded corners match Figma's "cut-out" look
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'As $title',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.black,
                    child: Icon(
                      Icons.arrow_forward,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
