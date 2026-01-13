// lib/utils/custom_validators.dart
import '../export.dart';

class DynamicFieldMatchValidator extends FieldValidator<String> {
  final TextEditingController matchFieldController;
  final String errorMessage;

  DynamicFieldMatchValidator(
    this.matchFieldController, {
    required this.errorMessage,
  }) : super(errorMessage);

  @override
  bool isValid(String? value) {
    // Reads the value dynamically every time validation runs
    return value == matchFieldController.text;
  }
}

class FormValidations {
  String? requiredField(String? value, {String? errorText}) {
    if (value!.isEmpty) {
      return "This field is required.";
    }
    return null;
  }

  PatternValidator passwordValidateField() {
    return PatternValidator(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_])[A-Za-z\d\W_]{8,}$',
      errorText:
          "Password must be 8+ characters with uppercase, number & special character.",
    );
  }

  PatternValidator allowsOnlyLettersValidateField() {
    return PatternValidator(
      r'^[a-zA-Z\s]+$',
      errorText: "Please enter a valid input (letters and spaces only).",
    );
  }

  MultiValidator validation({
    required String type,
    required MultiValidator multiValidator,
    required bool isRequired,
    String? errorText,
    String fieldName = "",
    TextEditingController? matchField,
  }) {
    if (isRequired) {
      multiValidator.validators.add(
        RequiredValidator(
          errorText:
              errorText ??
              (fieldName != ""
                  ? "$fieldName is required."
                  : "This field is required."),
        ),
      );
    }

    switch (type) {
      case "password":
        multiValidator.validators.add(passwordValidateField());
        break;
      case "email":
        multiValidator.validators.add(
          EmailValidator(errorText: "Please enter a valid email address."),
        );
        break;
      case "email_match":
        if (matchField != null) {
          multiValidator.validators.add(
            DynamicFieldMatchValidator(
              matchField,
              errorMessage: errorText ?? "Emails do not match.",
            ),
          );
        }
        break;
      case "password_match":
        if (matchField != null) {
          multiValidator.validators.add(
            DynamicFieldMatchValidator(
              matchField,
              errorMessage: errorText ?? "Passwords do not match.",
            ),
          );
        }
        break;
      case "allows_only_letters":
        multiValidator.validators.add(allowsOnlyLettersValidateField());
        break;
    }
    return multiValidator;
  }
}
