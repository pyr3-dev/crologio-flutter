import 'package:flutter/services.dart';
import '../../crologio_ui_library.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Widget? suffixIcon;
  final bool? obscureText;
  final Widget? prefixIcon;
  final String? labelText;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final int? minLines;
  final int? errorMaxLines;
  final double? height;
  final double? width;
  final int? maxLines;
  final ValueChanged? onChanged;
  final void Function()? onTogglePassword;
  final int? maxLength;
  final TextEditingController? editingController;
  final TextInputType? keyboardType;
  final bool changeTextStyle;
  final bool? readOnly;
  final EdgeInsets? contentPadding;
  final TextInputAction? textInputAction;
  final TextStyle? hintStyle;
  final TextStyle? lableStyle;
  final TextStyle? style;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onEditingComplete;
  final MultiValidator? validator;
  final List<TextInputFormatter>? inputFormatters;
  final AutovalidateMode? autovalidateMode;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final Color? fillColor;
  final TextAlign? textAlign;
  final TextCapitalization? textCapitalization;

  const CustomTextField({
    required this.hintText,
    this.onChanged,
    this.fillColor,
    this.contentPadding,
    this.onFieldSubmitted,
    this.labelText,
    this.validator,
    this.textInputAction,
    this.changeTextStyle = false,
    this.height,
    this.width,
    this.onEditingComplete,
    this.minLines,
    this.focusNode,
    this.maxLines,
    this.errorMaxLines,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.lableStyle,
    this.hintStyle,
    this.style,
    this.suffixIcon,
    this.prefixIcon,
    this.inputFormatters,
    this.obscureText,
    this.editingController,
    this.maxLength,
    this.onTogglePassword,
    this.keyboardType,
    this.readOnly,
    this.autovalidateMode,
    this.textCapitalization,
    this.onTap,
    super.key,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    InputBorder inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.r5),
      borderSide: BorderSide(width: 0, color: Colors.transparent),
    );
    return SizedBox(
      height: height,
      width: width,
      child: TextFormField(
        key: key,
        onTap: onTap,

        onTapOutside: (event) {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        onTapUpOutside: (event) {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        style: GoogleFonts.nunito(
          color: context.themeData.colorScheme.onSurfaceVariant,
          fontSize: AppSizes.s18,
          fontWeight: FontWeight.w600,
        ),

        textAlign: textAlign ?? TextAlign.start,
        autovalidateMode: autovalidateMode ?? AutovalidateMode.disabled,
        onFieldSubmitted: onFieldSubmitted,
        onEditingComplete: onEditingComplete,
        focusNode: focusNode,
        onChanged: onChanged,
        textCapitalization: textCapitalization ?? TextCapitalization.none,
        inputFormatters:
            inputFormatters ??
            [FilteringTextInputFormatter.deny(RegExp(r'^\s'))],
        validator: (validator ?? MultiValidator([])).call,
        readOnly: readOnly ?? false,
        textAlignVertical: TextAlignVertical.center,
        textInputAction: textInputAction,
        controller: editingController,
        cursorColor: Theme.of(context).colorScheme.primary,
        keyboardType: keyboardType ?? TextInputType.text,
        obscureText: obscureText ?? false,
        decoration: InputDecoration(
          counterText: "",
          alignLabelWithHint: true,
          labelText: labelText,
          filled: true,
          fillColor: Theme.of(context).colorScheme.onPrimary,
          hintText: hintText,
          hintStyle: hintStyle,

          prefixIcon: prefixIcon,
          border: border ?? inputBorder,
          enabledBorder: enabledBorder ?? inputBorder,
          errorBorder: errorBorder ?? inputBorder,
          labelStyle:
              lableStyle ??
              GoogleFonts.nunito(
                color: AppTheme.onSurfaceVariantLight,
                fontSize: AppSizes.s16,
                fontWeight: FontWeight.w600,
              ),

          errorMaxLines: errorMaxLines ?? 5,
          disabledBorder: focusedBorder ?? inputBorder,
          focusedErrorBorder: focusedBorder ?? inputBorder,
          focusedBorder: focusedBorder ?? inputBorder,
          suffixIcon: suffixIcon,
        ),
        minLines: minLines ?? 1,
        maxLines: maxLines ?? 1,
        maxLength: maxLength,
      ),
    );
  }
}
