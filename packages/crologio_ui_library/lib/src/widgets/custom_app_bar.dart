import 'package:crologio_ui_library/crologio_ui_library.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onPressed;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onPressed,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0.0,
      backgroundColor: context.themeData.scaffoldBackgroundColor,
      elevation: 0,
      title: Text(
        title,
        style: context.themeData.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w500,
          color: context.themeData.colorScheme.secondary,
          fontSize: FontSizes.f18,
        ),
      ),
      actions: actions,
      leading: InkWell(
        onTap:
            onPressed ??
            () {
              Get.back();
            },
        child: Icon(
          Icons.arrow_back,
          color: context.themeData.colorScheme.secondary,
        ),
      ),
    );
  }
}
