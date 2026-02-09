import 'dart:io';
import 'package:crologio/export.dart';
import 'package:crologio/presentation/coach/invoice_detail/invoice_preview_screen.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';
import 'package:flutter_quill_delta_from_html/flutter_quill_delta_from_html.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

class InvoiceDetailController extends GetxController {
  final _log = Logger('InvoiceDetailController');

  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);
  final invoice = Rx<InvoiceResponse?>(null);
  final userData = Rx<UserResponse?>(null);
  final isUpdatingPaymentInfo = false.obs;
  final paymentInfoUpdateError = Rx<String?>(null);
  final isUploadingLogo = false.obs;
  final logoUploadError = Rx<String?>(null);
  final isSendingEmail = false.obs;
  final sendEmailError = Rx<String?>(null);
  final isMarkingAsPaid = false.obs;
  final markAsPaidError = Rx<String?>(null);

  late QuillController quillController;
  late ScrollController scrollController;
  late FocusNode focusNode;

  @override
  void onInit() {
    super.onInit();
    quillController = QuillController.basic();
    scrollController = ScrollController();
    focusNode = FocusNode();
    invoice.value = Get.arguments as InvoiceResponse?;
    if (invoice.value != null) {
      _loadUserData();
    }
  }

  @override
  void onClose() {
    quillController.dispose();
    scrollController.dispose();
    focusNode.dispose();
    super.onClose();
  }

  /// Fetch user data from API
  Future<void> _loadUserData() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;

      final inv = invoice.value;
      if (inv == null) {
        throw Exception('Invoice not found');
      }

      _log.info(
        'InvoiceDetailController: Fetching user data for coach: ${inv.coachId}',
      );

      userData.value = await invoiceApiClient.fetchUserById(inv.coachId);
      _log.info('InvoiceDetailController: User data loaded');

      // Load payment info from userData after it's fetched
      _loadPaymentInfoFromUserData();
    } catch (e) {
      _log.severe('InvoiceDetailController: Failed to fetch user data', e);
      errorMessage.value = 'Failed to load invoice details. Please try again.';
      ShowCustomToast().showErrorToast(description: errorMessage.value!);
    } finally {
      isLoading.value = false;
    }
  }

  /// Load payment info from userData (called after API fetch)
  void _loadPaymentInfoFromUserData() {
    final paymentInfo = userData.value?.paymentInfo;
    if (paymentInfo != null && paymentInfo.isNotEmpty) {
      _log.info('Loading payment info into editor');
      try {
        // Convert HTML to Quill delta using the official package
        final converter = HtmlToDelta();
        final delta = converter.convert(paymentInfo);
        final document = Document.fromDelta(delta);
        quillController.document = document;
      } catch (e) {
        _log.warning('Failed to parse HTML: $e, loading as plain text');
        // Fallback: load as plain text if HTML parsing fails
        quillController.document.insert(0, paymentInfo);
      }
    }
  }

  /// Convert Quill delta to HTML for saving
  String getPaymentInfoAsHTML() {
    final delta = quillController.document.toDelta();
    // Convert operations to JSON format for the converter
    final operations = delta
        .map((op) => op.toJson())
        .toList()
        .cast<Map<String, dynamic>>();
    final converter = QuillDeltaToHtmlConverter(operations);
    return converter.convert();
  }

  /// Update payment info via API
  Future<void> updatePaymentInfo() async {
    try {
      isUpdatingPaymentInfo.value = true;
      paymentInfoUpdateError.value = null;

      final coachId = userData.value?.id;
      if (coachId == null) {
        throw Exception('Coach ID not found');
      }

      final paymentInfoHTML = getPaymentInfoAsHTML();
      await invoiceApiClient.updateUserById(coachId, {
        'paymentInfo': paymentInfoHTML,
      });

      _log.info('Payment info updated successfully');

      // Update local userData with the new payment info
      userData.value = userData.value?.copyWith(paymentInfo: paymentInfoHTML);

      ShowCustomToast().showSuccessToast(
        description: 'Payment information updated successfully!',
      );
    } catch (e) {
      _log.severe('Failed to update payment info', e);
      paymentInfoUpdateError.value =
          'Failed to update payment information. Please try again.';
      ShowCustomToast().showErrorToast(
        description: paymentInfoUpdateError.value!,
      );
    } finally {
      isUpdatingPaymentInfo.value = false;
    }
  }

  /// Refresh data
  Future<void> refreshInvoices() async {
    await _loadUserData();
  }

  Future<void> onMarkPaid() async {
    try {
      isMarkingAsPaid.value = true;
      markAsPaidError.value = null;

      final inv = invoice.value;
      if (inv == null) {
        throw Exception('Invoice not found');
      }

      _log.info('Marking invoice as paid: ${inv.id}');
      await invoiceApiClient.markInvoiceAsPaid(inv.id);

      _log.info('Invoice marked as paid successfully');
      ShowCustomToast().showSuccessToast(
        description: 'Invoice marked as paid!',
      );

      // Update invoice status locally
      final updatedInvoice = inv.copyWith(status: 'Paid');
      invoice.value = updatedInvoice;
    } catch (e) {
      _log.severe('Failed to mark invoice as paid', e);
      markAsPaidError.value = 'Failed to mark as paid. Please try again.';
      ShowCustomToast().showErrorToast(description: markAsPaidError.value!);
    } finally {
      isMarkingAsPaid.value = false;
    }
  }

  Future<void> onNotify() async {
    try {
      isSendingEmail.value = true;
      sendEmailError.value = null;

      final inv = invoice.value;
      if (inv == null) {
        throw Exception('Invoice not found');
      }

      _log.info('Sending invoice email for invoice: ${inv.id}');
      await invoiceApiClient.sendInvoiceEmail(inv.id);

      _log.info('Invoice email sent successfully');
      ShowCustomToast().showSuccessToast(
        description: 'Invoice sent successfully!',
      );
    } catch (e) {
      _log.severe('Failed to send invoice email', e);
      sendEmailError.value = 'Failed to send invoice. Please try again.';
      ShowCustomToast().showErrorToast(description: sendEmailError.value!);
    } finally {
      isSendingEmail.value = false;
    }
  }

  void onPreview() {
    final inv = invoice.value;
    if (inv != null) {
      _log.info('Opening invoice preview for: ${inv.id}');
      Get.to(
        () => InvoicePreviewScreen(invoice: inv, userData: userData.value),
      );
    }
  }

  void onChangeLogo() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        await uploadLogo(pickedFile.path);
      }
    } catch (e) {
      _log.severe('Error picking image', e);
      ShowCustomToast().showErrorToast(description: 'Failed to pick image');
    }
  }

  /// Compress image to reduce file size
  Future<String?> _compressImage(String imagePath) async {
    try {
      final File originalFile = File(imagePath);
      final int originalSize = originalFile.lengthSync();
      _log.info(
        'Original image size: ${(originalSize / 1024 / 1024).toStringAsFixed(2)} MB',
      );

      // Compress the image with quality 85 and target max width/height
      final XFile? compressedFile =
          await FlutterImageCompress.compressAndGetFile(
            imagePath,
            imagePath
                .replaceAll('.jpg', '_compressed.jpg')
                .replaceAll('.png', '_compressed.png'),
            quality: 85,
            minWidth: 1024,
            minHeight: 1024,
            format: CompressFormat.jpeg,
          );

      if (compressedFile != null) {
        final compressedSize = await File(compressedFile.path).length();
        _log.info(
          'Compressed image size: ${(compressedSize / 1024 / 1024).toStringAsFixed(2)} MB',
        );
        return compressedFile.path;
      }

      return imagePath; // Return original if compression fails
    } catch (e) {
      _log.warning('Image compression failed, using original', e);
      return imagePath;
    }
  }

  /// Upload invoice logo to S3
  Future<void> uploadLogo(String imagePath) async {
    try {
      isUploadingLogo.value = true;
      logoUploadError.value = null;

      _log.info('Uploading invoice logo from: $imagePath');

      // Compress image before upload to avoid 413 errors
      final compressedPath = await _compressImage(imagePath);
      if (compressedPath == null) {
        throw Exception('Failed to prepare image for upload');
      }

      final response = await invoiceApiClient.uploadInvoiceLogo(compressedPath);

      _log.info('Logo uploaded successfully');
      // Update the invoice logo URL if the API returns it
      if (response['invoiceLogoUrl'] != null) {
        userData.value = userData.value?.copyWith(
          invoiceLogoUrl: response['invoiceLogoUrl'] as String?,
        );
      }
      ShowCustomToast().showSuccessToast(
        description: 'Logo updated successfully!',
      );
    } catch (e) {
      _log.severe('Failed to upload logo', e);
      logoUploadError.value = 'Failed to upload logo. Please try again.';
      ShowCustomToast().showErrorToast(description: logoUploadError.value!);
    } finally {
      isUploadingLogo.value = false;
    }
  }
}
