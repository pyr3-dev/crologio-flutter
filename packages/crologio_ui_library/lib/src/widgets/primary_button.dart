// Primary Button Widget (Handles both Active and Inactive states)

import 'package:crologio_ui_library/crologio_ui_library.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? activeIconColor;
  final Color? activeBackgroundColor;
  final Color? inactiveBackgroundColor;
  final TextStyle? activeTextStyle;
  final TextStyle? inactiveTextStyle;
  final IconData? icon;
  final bool isLoading;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.padding,
    this.activeIconColor,
    this.activeBackgroundColor = AppTheme.secondaryLight, // Byzantine Blue
    this.inactiveBackgroundColor =
        AppTheme.onPrimaryContainerLight, // Light Grey
    this.activeTextStyle,
    this.inactiveTextStyle,
    this.icon,
    this.isLoading = false,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    // Determine if button is active based on onPressed and loading state
    final bool isActive = onPressed != null && !isLoading;
    final Color bgColor = isActive
        ? activeBackgroundColor!
        : inactiveBackgroundColor!;
    final Color textColor = isActive
        ? context.themeData.colorScheme.onSurfaceVariant
        : context.themeData.colorScheme.onSurface;
    final Color iconColor = isActive
        ? activeIconColor ?? context.themeData.colorScheme.onPrimary
        : context.themeData.colorScheme.onPrimaryContainer;
    final Color progressColor = isActive
        ? context.themeData.colorScheme.onPrimary
        : context.themeData.colorScheme.primary;

    return SizedBox(
      width: width ?? context.sizeWidth,
      height:
          height ??
          (Responsive.isMobile(context) ? AppSizes.s50 : AppSizes.s40),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          disabledBackgroundColor: bgColor,
          foregroundColor: textColor,
          disabledForegroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.r10),
          ),
          padding: padding ?? EdgeInsets.symmetric(horizontal: Insets.i16),
        ),
        child: isLoading
            ? CircularAnimationIndicator(color: progressColor)
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: AppSizes.s18, color: iconColor),
                    HSpace(AppSizes.s8),
                  ],
                  Flexible(
                    child: Text(
                      text,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: false,
                      style: isActive
                          ? (activeTextStyle ??
                                context.textTheme.titleMedium?.copyWith(
                                  color: textColor,
                                  fontSize: AppSizes.s16,
                                ))
                          : (inactiveTextStyle ??
                                context.textTheme.titleMedium?.copyWith(
                                  color: textColor,
                                  fontSize: AppSizes.s16,
                                )),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
