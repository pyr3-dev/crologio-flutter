// ignore_for_file: unused_element, unused_element_parameter

import 'package:crologio/export.dart';
import 'package:crologio/presentation/coach/invoice_detail/invoice_detail_controller.dart';
import 'package:flutter_quill/flutter_quill.dart';

class InvoiceDetailScreen extends GetView<InvoiceDetailController> {
  const InvoiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(InvoiceDetailController());
    return Scaffold(
      drawer: CoachDrawer(),
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: const GlobalAppbar(title: 'Invoice Detail'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularAnimationIndicator(
              size: 50,
              color: CrologioTheme.primaryColor,
            ),
          );
        }

        if (controller.errorMessage.value != null) {
          return _errorState(
            message: controller.errorMessage.value!,
            onRetry: controller.refreshInvoices,
          );
        }

        final invoice = controller.invoice.value;
        if (invoice == null) {
          return _emptyState();
        }

        return RefreshIndicator(
          onRefresh: controller.refreshInvoices,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SafeArea(
              child: Column(
                children: [
                  _topHeader(context, invoice),
                  const SizedBox(height: 16),
                  _invoiceCard(context, invoice),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        );
      }),
      bottomNavigationBar: _bottomBar(context),
    );
  }

  // ---------------- TOP HEADER ----------------
  Widget _topHeader(BuildContext context, InvoiceResponse invoice) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
      decoration: const BoxDecoration(
        color: Color(0xFF1F4866),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${invoice.coach.firstName} ${invoice.coach.lastName}',
                  style: context.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Transform.scale(
                  scaleY: .8,
                  child: Image.asset(
                    "assets/images/Arrow.png",
                    fit: BoxFit.fitWidth,
                    width: double.infinity,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  '${invoice.student.firstName} ${invoice.student.lastName}',
                  style: context.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                invoice.formattedDate,
                style: context.textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 24),
              Text(
                invoice.formattedTime,
                style: context.textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- CARD ----------------

  Widget _invoiceCard(BuildContext context, InvoiceResponse invoice) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- TOP ROW (COACH + INVOICE RIGHT) ----------------
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Coach Profile
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 46,
                      backgroundImage: invoice.coach.profilePictureUrl == null
                          ? AssetImage(AssetConstants.placeholderPNG)
                          : NetworkImage(
                              AppConstants.s3AvatarUrl +
                                  invoice.coach.profilePictureUrl!,
                            ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${invoice.coach.firstName} ${invoice.coach.lastName}',
                      style: context.textTheme.labelLarge?.copyWith(
                        color: Colors.black,

                        // fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),

                    _tag(context, "Coach", const Color(0xFFFFD977)),
                    const SizedBox(height: 10),
                    _greyText(context, invoice.coach.email),
                    const SizedBox(height: 6),
                    _greyText(context, "12 A\nwo10 bul"),
                  ],
                ),

                const SizedBox(width: 12),

                // Right side invoice block
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "INVOICE",
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Invoice ID: #${invoice.id.substring(invoice.id.length - 8, invoice.id.length).toUpperCase()}",
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w500,

                          color: Colors.black.withValues(alpha: 0.45),
                        ),
                      ),

                      const SizedBox(height: 22),

                      Text(
                        "Amount",
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 32,
                            width: 32,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              "€",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            invoice.amount,
                            style: context.textTheme.headlineSmall?.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      _infoRow(
                        context,
                        "assets/images/Calendar.png",
                        invoice.formattedDate,
                      ),
                      const SizedBox(height: 10),
                      _infoRow(
                        context,
                        "assets/images/squareClock.png",
                        invoice.formattedTime,
                      ),

                      const SizedBox(height: 14),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Image.asset(
                            "assets/images/ConnectionStatusOn.png",
                            height: 18,
                            width: 18,
                          ),
                          SizedBox(width: 4),
                          Text(
                            invoice.displayStatus,
                            style: context.textTheme.labelSmall?.copyWith(
                              color: invoice.displayStatus == "Paid"
                                  ? Colors.green
                                  : invoice.displayStatus == "Unpaid"
                                  ? Colors.red
                                  : Colors.orange,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ---------------- BILLED TO ----------------
            Text(
              "Billed to",
              style: context.textTheme.headlineMedium?.copyWith(),
            ),
            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left student profile
                Flexible(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 46,
                        backgroundImage:
                            invoice.student.profilePictureUrl == null
                            ? AssetImage(AssetConstants.placeholderPNG)
                            : NetworkImage(
                                AppConstants.s3AvatarUrl +
                                    invoice.coach.profilePictureUrl!,
                              ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        invoice.studentName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      _tag(context, "Student", const Color(0xFF88F58A)),
                      const SizedBox(height: 10),
                      _greyText(context, invoice.student.email),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Right breakdown box
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.only(
                      left: 10,
                      right: 10,
                      bottom: 10,
                    ),

                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 7,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F3),
                          ),
                          child: const Text(
                            "Breakdown",
                            style: TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                        const SizedBox(height: 12),

                        Stack(
                          children: [
                            Column(
                              children: [
                                _breakRow(
                                  context,
                                  "Session Fee",
                                  "€${_calculateSessionFee(invoice.amount)}",
                                ),
                                const SizedBox(height: 12),
                                _breakRow(
                                  context,
                                  "Tax",
                                  "€${_calculateTax(invoice.amount)}",
                                ),
                                const SizedBox(height: 12),
                                _breakRow(
                                  context,
                                  "Total",
                                  "€${invoice.amount}",
                                  bold: true,
                                ),
                              ],
                            ),
                            Positioned(
                              top: 2,
                              bottom: 2,
                              right: 80, // ✅ value ke left me line
                              child: Container(
                                width: 1,
                                color: Colors.black.withValues(alpha: 0.35),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // ----- PAYMENT INFO SECTION ----------------
            const SizedBox(height: 24),
            Text(
              "Payment Information",
              style: context.textTheme.headlineMedium?.copyWith(),
            ),
            const SizedBox(height: 12),
            Container(
              constraints: const BoxConstraints(minHeight: 250),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300, width: 1),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  QuillSimpleToolbar(
                    controller: controller.quillController,
                    config: QuillSimpleToolbarConfig(
                      showBoldButton: true,
                      showItalicButton: true,
                      showUnderLineButton: true,
                      showStrikeThrough: true,
                      showInlineCode: true,
                      showColorButton: false,
                      showBackgroundColorButton: true,
                      showSearchButton: false,
                      multiRowsDisplay: true,
                    ),
                  ),
                  SizedBox(
                    height: 250,
                    child: QuillEditor(
                      config: QuillEditorConfig(
                        padding: const EdgeInsets.all(12),
                        placeholder: "Add payment notes here...",
                        autoFocus: false,
                        expands: false,
                      ),
                      controller: controller.quillController,
                      scrollController: controller.scrollController,
                      focusNode: controller.focusNode,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.isUpdatingPaymentInfo.value
                      ? null
                      : controller.updatePaymentInfo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1F4866),
                    disabledBackgroundColor: Colors.grey.shade400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: controller.isUpdatingPaymentInfo.value
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Update Payment Information',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ),
            // ---------------- LOGO SECTION ----------------
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      "Logo",
                      style: context.textTheme.headlineMedium?.copyWith(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Obx(() {
                    final logoUrl =
                        controller.userData.value?.finalInvoiceLogoUrl;
                    return logoUrl != null && logoUrl.isNotEmpty
                        ? Image.network(
                            logoUrl,
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                AssetConstants.placeholderPNG,
                                height: 100,
                                width: 100,
                                fit: BoxFit.contain,
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                height: 100,
                                width: 100,
                                alignment: Alignment.center,
                                child: SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      CrologioTheme.primaryColor,
                                    ),
                                  ),
                                ),
                              );
                            },
                          )
                        : Image.asset(
                            "assets/images/logo.png",
                            height: 52,
                            width: 52,
                            fit: BoxFit.contain,
                          );
                  }),

                  const SizedBox(height: 10),
                  Obx(
                    () => InkWell(
                      onTap: controller.isUploadingLogo.value
                          ? null
                          : controller.onChangeLogo,
                      child: controller.isUploadingLogo.value
                          ? const SizedBox(
                              height: 16,
                              width: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF9F31FF),
                                ),
                              ),
                            )
                          : Text(
                              "Change",
                              style: context.textTheme.labelLarge?.copyWith(
                                color: Color(0xFF9F31FF),
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),

            // const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  // ---------------- BOTTOM BAR ----------------
  Widget _bottomBar(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 40),
        decoration: const BoxDecoration(color: Color(0xFF104B6B)),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          reverse: true,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _bottomButton(
                context: context,
                icon: Icons.preview,
                label: 'Preview',
                bg: const Color(0xFF52B5FF),
                onTap: () => controller.onPreview(),
              ),
              const SizedBox(width: 10),
              Obx(() {
                final invoice = controller.invoice.value;
                final isUnpaid = invoice?.displayStatus == 'Unpaid';
                return isUnpaid
                    ? _bottomButton(
                        // icon: Icons.credit_card,
                        assetPath: "assets/images/MagneticCard.png",
                        label: controller.isMarkingAsPaid.value
                            ? "...marking"
                            : "Mark as paid",
                        bg: const Color(0xFF52FF94),
                        onTap: controller.isMarkingAsPaid.value
                            ? null
                            : () => controller.onMarkPaid(),
                        context: context,
                      )
                    : SizedBox.shrink();
              }),
              Obx(() {
                final invoice = controller.invoice.value;
                final isUnpaid = invoice?.displayStatus == 'Unpaid';
                return isUnpaid ? const SizedBox(width: 10) : SizedBox.shrink();
              }),
              Obx(
                () => _bottomButton(
                  context: context,
                  assetPath: "assets/images/Email.png",
                  // icon: Icons.mail_outline_rounded,
                  label: controller.isSendingEmail.value
                      ? "...sending"
                      : "Notify",
                  bg: const Color(0xFFE5FF52),
                  onTap: controller.isSendingEmail.value
                      ? null
                      : () => controller.onNotify(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- HELPERS (Same class me) ----------------

  Widget _circleAvatar({double size = 84}) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: const Color(0xFFE9E9E9),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Icon(Icons.person, size: 44),
    );
  }

  Widget _tag(BuildContext context, String text, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: context.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w500,

          // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
        ),
      ),
    );
  }

  Widget _greyText(BuildContext context, String text, {bool bold = false}) {
    return Text(
      text,
      overflow: TextOverflow.ellipsis,
      maxLines: 5,
      style: context.textTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.w500,
        color: Colors.black.withValues(alpha: 0.45),
      ),
    );
  }

  Widget _infoRow(BuildContext context, String imagee, String label) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Image.asset(imagee, height: 18, width: 18),
        const SizedBox(width: 8),
        Text(
          label,
          style: context.textTheme.bodySmall?.copyWith(
            color: Colors.black.withValues(alpha: 0.45),

            // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _breakRow(
    BuildContext context,
    String label,
    String value, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),

          Text(value, style: context.textTheme.bodyMedium?.copyWith()),
        ],
      ),
    );
  }

  Widget _bottomButton({
    required BuildContext context,
    String? assetPath,
    IconData? icon,
    required String label,
    required Color bg,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        height: 42,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (assetPath != null)
              Image.asset(assetPath, height: 16, width: 16)
            else if (icon != null)
              Icon(icon, color: Colors.black, size: 16),
            if (assetPath != null || icon != null) const SizedBox(width: 10),
            Text(
              label,
              style: context.textTheme.labelLarge?.copyWith(
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorState({required String message, required VoidCallback onRetry}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
          const SizedBox(height: 16),
          const Text('Error Loading Invoices'),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(message, textAlign: TextAlign.center),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_outlined, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          const Text('No Invoices Found'),
        ],
      ),
    );
  }

  String _calculateSessionFee(String amount) {
    final total = double.parse(amount);
    final sessionFee = total / 1.19;
    return sessionFee.toStringAsFixed(2);
  }

  String _calculateTax(String amount) {
    final total = double.parse(amount);
    final sessionFee = total / 1.19;
    final tax = total - sessionFee;
    return tax.toStringAsFixed(2);
  }
}
