import 'package:form_field_validator/form_field_validator.dart';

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
      r'^[a-zA-Z\s]+$', // Allows only letters (both uppercase and lowercase) and spaces
      errorText: "Please enter a valid input (letters and spaces only).",
    );
  }

  MultiValidator validation({
    required String type,
    required MultiValidator multiValidator,
    required bool isRequired,
    String? errorText,
    String fieldName = "",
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
          EmailValidator(errorText: "Please entre a valid email address."),
        );
        break;
      case "allows_only_letters":
        multiValidator.validators.add(allowsOnlyLettersValidateField());
        break;
    }
    return multiValidator;
  }
}
