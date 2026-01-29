import 'package:crologio/export.dart';
import 'package:crologio/presentation/coach/qr_code/qr_code_controller.dart';
import 'package:qr_flutter/qr_flutter.dart';

enum _ShareOption { email, whatsApp }

class QrCodeScreen extends GetView<QrCodeController> {
  const QrCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CoachDrawer(),
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F4C66),
        elevation: 0,
        title: Text(
          'Invite Students',
          style: context.textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTapDown: (details) {},
              child: Stack(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                  Text("1"),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 28),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _qrCard(context),
                    const SizedBox(height: 22),
                    _buttonsRow(context),
                    const SizedBox(height: 22),
                    _howItWorks(context),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- QR CARD ----------------
  Widget _qrCard(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 14,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final qrSize = constraints.maxWidth - 24; // 12 padding on each side
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    height: qrSize,
                    width: qrSize,
                    child: Obx(() {
                      if (controller.isLoading.value) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (controller.errorMessage.value.isNotEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Colors.red,
                                size: 40,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                controller.errorMessage.value,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      return QrImageView(
                        data: controller.qrData.value,
                        version: QrVersions.auto,
                        size: qrSize,
                        backgroundColor: Colors.white,
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => Text(
                  controller.selectedType.value.label,
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "SCAN ME",
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ---------------- BUTTONS ----------------
  Widget _buttonsRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 52,
              child: PopupMenuButton<QrCodeType>(
                onSelected: controller.onSelectQrType,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                itemBuilder: (_) => QrCodeType.values
                    .map(
                      (type) =>
                          PopupMenuItem(value: type, child: Text(type.label)),
                    )
                    .toList(),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF52B1FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Generate",
                        style: context.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: SizedBox(
              height: 52,
              child: PopupMenuButton<_ShareOption>(
                onSelected: (option) {
                  switch (option) {
                    case _ShareOption.email:
                      _showEmailDialog(context);
                    case _ShareOption.whatsApp:
                      controller.shareViaWhatsApp();
                  }
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: _ShareOption.email,
                    child: Text('Send By Email'),
                  ),
                  PopupMenuItem(
                    value: _ShareOption.whatsApp,
                    child: Text('Send By WhatsApp'),
                  ),
                ],
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF152FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/Share.png",
                        height: 28,
                        width: 28,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Share",
                        style: context.textTheme.titleLarge?.copyWith(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- EMAIL DIALOG ----------------
  void _showEmailDialog(BuildContext context) {
    final emailController = TextEditingController();

    ResponsivePopup.showCustomDialog(
      context: context,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send Invite Link',
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You can send the invite link via email (through our mailer)',
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: 'Enter email',
              keyboardType: TextInputType.emailAddress,
              editingController: emailController,
              fillColor: Colors.grey.shade200,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: Obx(
                () => ElevatedButton(
                  onPressed: controller.isSendingEmail.value
                      ? null
                      : () {
                          final email = emailController.text.trim();
                          if (email.isNotEmpty) {
                            controller.sendInviteByEmail(email);
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F4C66),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: controller.isSendingEmail.value
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Send Email',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- HOW IT WORKS ----------------
  Widget _howItWorks(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "How it works:",
            style: context.textTheme.titleLarge?.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            "1. Student will scan the qr code",
            style: context.textTheme.bodyLarge?.copyWith(color: Colors.black),
          ),
          SizedBox(height: 6),
          Text(
            "2. The student will register using their email",
            style: context.textTheme.bodyLarge?.copyWith(color: Colors.black),
          ),
          SizedBox(height: 6),
          Text(
            "3. The student is connected to the coach",
            style: context.textTheme.bodyLarge?.copyWith(color: Colors.black),
          ),
        ],
      ),
    );
  }
}
