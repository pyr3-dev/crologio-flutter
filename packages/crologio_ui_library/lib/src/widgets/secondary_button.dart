// Secondary Button Widget

import 'package:crologio_ui_library/crologio_ui_library.dart';

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color borderColor;
  final TextStyle? textStyle;
  final IconData? icon;
  final bool isLoading;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const SecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor, // Alice Blue
    this.borderColor = AppTheme.primaryLight, // Byzantine Blue
    this.textStyle,
    this.icon,
    this.isLoading = false,
    this.width,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? context.sizeWidth,
      height:
          height ??
          (Responsive.isMobile(context) ? AppSizes.s50 : AppSizes.s40),
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor:
              backgroundColor ?? context.themeData.colorScheme.onSecondary,
          foregroundColor: borderColor,
          side: BorderSide(color: borderColor, width: AppSizes.s1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.r30),
          ),
          padding: padding ?? EdgeInsets.symmetric(horizontal: Insets.i16),
        ),
        child: isLoading
            ? CircularAnimationIndicator(color: borderColor)
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: AppSizes.s18, color: borderColor),
                    HSpace(AppSizes.s8),
                  ],
                  Flexible(
                    child: Text(
                      text,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: false,

                      style:
                          textStyle ??
                          context.textTheme.titleMedium?.copyWith(
                            color: borderColor,
                            fontWeight: FontWeight.bold,
                            fontSize: AppSizes.s18,
                          ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
