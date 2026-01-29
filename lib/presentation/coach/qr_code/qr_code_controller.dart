import 'package:crologio/export.dart';
import 'package:url_launcher/url_launcher.dart';

enum QrCodeType {
  lifetimeWithConfirm(
    label: 'Lifetime QR Code (Confirmation Needed)',
    endpoint: ApiConstants.qrLifetimeWithConfirm,
  ),
  oneMonth(
    label: '1 Month Expiry QR Code',
    endpoint: ApiConstants.qr1MonthNoConfirm,
  ),
  oneWeek(
    label: '1 Week Expiry QR Code',
    endpoint: ApiConstants.qr1WeekNoConfirm,
  ),
  oneDay(label: '1 Day Expiry QR Code', endpoint: ApiConstants.qr1DayNoConfirm);

  final String label;
  final String endpoint;

  const QrCodeType({required this.label, required this.endpoint});
}

class QrCodeController extends GetxController {
  final qrData = ''.obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  final selectedType = QrCodeType.lifetimeWithConfirm.obs;
  final isSendingEmail = false.obs;

  @override
  void onInit() {
    super.onInit();
    _fetchQrCode(QrCodeType.lifetimeWithConfirm);
  }

  Future<void> _fetchQrCode(QrCodeType type) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      selectedType.value = type;
      final url = await coachDashboardApiClient.generateQRCode(type.endpoint);
      qrData.value = url;
    } on ApiException catch (e) {
      errorMessage.value = e.message;
    } catch (e) {
      errorMessage.value = 'Failed to generate QR code';
    } finally {
      isLoading.value = false;
    }
  }

  void onSelectQrType(QrCodeType type) {
    _fetchQrCode(type);
  }

  Future<void> shareViaWhatsApp() async {
    if (qrData.value.isEmpty) return;

    final userData = getStorageService.getUserData();
    final coachName = '${userData?.firstName ?? ''} ${userData?.lastName ?? ''}'
        .trim();

    final message =
        "Hello, I'm $coachName and heres the link to register to my coach business: ${qrData.value}";

    final whatsappUrl = Uri.https('api.whatsapp.com', '/send/', {
      'text': message,
      'type': 'custom_url',
      'app_absent': '0',
    });

    await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
  }

  Future<void> sendInviteByEmail(String email) async {
    if (qrData.value.isEmpty) return;
    try {
      isSendingEmail.value = true;
      await coachDashboardApiClient.sendInviteLink(
        studentEmail: email,
        inviteLink: qrData.value,
      );
      Get.back();
      ShowCustomToast().showSuccessToast(
        description: 'Invite link sent successfully!',
      );
    } on ApiException catch (e) {
      ShowCustomToast().showErrorToast(description: e.message);
    } catch (e) {
      ShowCustomToast().showErrorToast(
        description: 'Failed to send invite link',
      );
    } finally {
      isSendingEmail.value = false;
    }
  }
}
