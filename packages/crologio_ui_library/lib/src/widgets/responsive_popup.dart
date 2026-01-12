// responsive_popup.dart
import 'package:flutter/foundation.dart';

import '../../crologio_ui_library.dart';

class ResponsivePopup {
  static void showCustomDialog({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) {
    if (kIsWeb) {
      _showWebDialog(
        context: context,
        child: child,
        barrierDismissible: barrierDismissible,
        barrierColor: barrierColor,
      );
    } else {
      _showAndroidDialog(
        context: context,
        child: child,
        barrierDismissible: barrierDismissible,
        barrierColor: barrierColor,
      );
    }
  }

  static void _showWebDialog({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? Colors.black54,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r12),
        ),
        elevation: 8,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500, minWidth: 320),
          child: child,
        ),
      ),
    );
  }

  static void _showAndroidDialog({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? Colors.black54,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r16),
        ),
        elevation: 4,
        child: child,
      ),
    );
  }
}

class ConfirmationPopup extends StatefulWidget {
  final String? title;
  final String message;
  final String confirmText;
  final String? cancelText;
  final TextStyle? cancelTextStyle;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;
  final Color? confirmColor;
  final IconData? icon;
  final bool isLoading;
  final bool isDestructive;
  final Command? commandToWatch; // Add this to watch command completion

  const ConfirmationPopup({
    super.key,
    this.title,
    required this.message,
    required this.confirmText,
    this.cancelText,
    this.cancelTextStyle,
    required this.onConfirm,
    this.onCancel,
    this.confirmColor,
    this.icon,
    this.isLoading = false,
    this.isDestructive = false,
    this.commandToWatch,
  });

  @override
  State<ConfirmationPopup> createState() => _ConfirmationPopupState();
}

class _ConfirmationPopupState extends State<ConfirmationPopup> {
  @override
  void initState() {
    super.initState();
    // Listen to command completion to auto-close popup
    if (widget.commandToWatch != null) {
      _listenToCommandCompletion();
    }
  }

  void _listenToCommandCompletion() {
    ever(widget.commandToWatch!.commandResult, (result) {
      if (result != null) {
        // Close popup after command completes (success or error)
        if (mounted) {
          Navigator.of(context).pop();
        }
        // Clear the result to avoid multiple triggers
        widget.commandToWatch!.clearResult();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Prevent back navigation during loading
      canPop: !widget.isLoading,
      child: _buildMaterialConfirmationPopup(context),
    );
  }

  Widget _buildMaterialConfirmationPopup(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: kIsWeb ? 400 : double.infinity),
      padding: EdgeInsets.all(AppSizes.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.icon != null) ...[
            Container(
              width: AppSizes.s60,
              height: AppSizes.s60,
              decoration: BoxDecoration(
                color:
                    (widget.confirmColor ??
                            (widget.isDestructive
                                ? context.themeData.colorScheme.error
                                : context.themeData.colorScheme.primary))
                        .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.r30),
              ),
              child: Icon(
                widget.icon,
                size: AppSizes.s30,
                color:
                    widget.confirmColor ??
                    (widget.isDestructive
                        ? context.themeData.colorScheme.error
                        : context.themeData.colorScheme.primary),
              ),
            ),
            VSpace(AppSizes.s20),
          ],

          if (widget.title != null) ...[
            Text(
              widget.title!,
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            VSpace(AppSizes.s16),
          ],

          Text(
            widget.message,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.themeData.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),

          // Show loading message when processing
          VSpace(AppSizes.s32),
          Row(
            children: [
              if (!widget.isLoading) ...[
                widget.cancelText == null
                    ? Container()
                    : Expanded(
                        child: TextButton(
                          onPressed:
                              widget.onCancel ??
                              () => Navigator.of(context).pop(),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: Insets.i16),
                            alignment: Alignment.center,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppRadius.r8),
                            ),
                          ),
                          child: Text(
                            widget.cancelText ?? "",
                            textAlign: TextAlign.center,
                            style:
                                widget.cancelTextStyle ??
                                TextStyle(
                                  color:
                                      context.themeData.colorScheme.onSurface,

                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ),
                HSpace(AppSizes.s16),
              ],
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.isLoading ? null : widget.onConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        widget.confirmColor ??
                        (widget.isDestructive
                            ? context.themeData.colorScheme.error
                            : context.themeData.colorScheme.primary),
                    foregroundColor: context.theme.colorScheme.onPrimary,
                    padding: EdgeInsets.symmetric(vertical: Insets.i16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r8),
                    ),
                  ),
                  child: widget.isLoading
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularAnimationIndicator(
                              size: AppSizes.s16,
                              color: context.themeData.colorScheme.onPrimary,
                            ),
                            HSpace(AppSizes.s8),
                            Text('Processing...'),
                          ],
                        )
                      : Text(widget.confirmText),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
