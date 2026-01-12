import 'package:crologio_ui_library/crologio_ui_library.dart';

class ShowCustomToast {
  // Common snackbar styling to avoid repetition
  void _showSnackbar({
    required String title,
    required String description,
    required Color backgroundColor,
    required Color textColor,
    required Color iconColor,
    IconData? icon,
  }) {
    Get.snackbar(
      title,
      description,
      snackPosition: SnackPosition.TOP,

      backgroundColor: backgroundColor,
      colorText: textColor,
      icon: icon != null ? Icon(icon, color: iconColor) : null,
      maxWidth: AppSizes.s500,
      margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
      snackStyle: SnackStyle.FLOATING,
      borderRadius: AppRadius.r12,
    );
  }

  Future<void> showSuccessToast({
    required String description,
    String? title = "Success",
  }) async {
    _showSnackbar(
      title: title ?? "Success",
      description: description,
      backgroundColor: Theme.of(Get.context!).colorScheme.onSecondaryContainer,
      textColor: Theme.of(Get.context!).colorScheme.onPrimary,
      iconColor: Theme.of(Get.context!).colorScheme.onPrimary,
      icon: Icons.check_circle_outline,
    );
  }

  Future<void> showErrorToast({
    required String description,
    String? title = "Error",
  }) async {
    _showSnackbar(
      title: title ?? "Error",
      description: description,
      iconColor: Theme.of(Get.context!).colorScheme.onError,
      backgroundColor: Theme.of(Get.context!).colorScheme.error,
      textColor: Theme.of(
        Get.context!,
      ).colorScheme.onError, // Use onError for better contrast
      icon: Icons.error_outline,
    );
  }
}
