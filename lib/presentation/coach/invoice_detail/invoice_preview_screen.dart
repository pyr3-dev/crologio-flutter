import 'dart:io';
import 'package:crologio/export.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_native_html_to_pdf/flutter_native_html_to_pdf.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart' as share_plus;
import 'package:cross_file/cross_file.dart';

class InvoicePreviewScreen extends StatelessWidget {
  final InvoiceResponse invoice;
  final UserResponse? userData;

  const InvoicePreviewScreen({required this.invoice, this.userData, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Invoice Preview'),
        backgroundColor: const Color(0xFF1F4866),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () => _generateAndSharePDF(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo section - shown separately for network image support
                if (userData?.finalInvoiceLogoUrl != null &&
                    (userData?.finalInvoiceLogoUrl ?? '').isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: SizedBox(
                        width: 120,
                        child: Image.network(
                          userData!.finalInvoiceLogoUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const SizedBox.shrink();
                          },
                        ),
                      ),
                    ),
                  ),
                Html(
                  data: _buildInvoiceHTMLWithoutTable(),
                  style: {
                    'body': Style(
                      fontSize: FontSize(14),
                      color: const Color(0xFF333333),
                      margin: Margins.zero,
                      padding: HtmlPaddings.zero,
                    ),
                    'h1': Style(
                      fontSize: FontSize(28),
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF1F4866),
                    ),
                    'h3': Style(
                      fontSize: FontSize(11),
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                    'p': Style(
                      fontSize: FontSize(13),
                      margin: Margins.zero,
                      padding: HtmlPaddings.zero,
                    ),
                    'strong': Style(fontWeight: FontWeight.bold),
                  },
                ),
                const SizedBox(height: 24),
                _buildBreakdownTable(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _generateAndSharePDF(BuildContext context) async {
    try {
      final htmlContent = _buildInvoiceHTMLWithoutTable();
      final invoiceNumber = invoice.id
          .substring(invoice.id.length - 8)
          .toUpperCase();
      final fileName = 'Invoice_$invoiceNumber';

      // Get application documents directory
      final Directory appDocDir = await getApplicationDocumentsDirectory();
      final String targetPath = appDocDir.path;

      // Create HtmlToPdfConverter instance and generate PDF
      final htmlToPdfConverter = HtmlToPdfConverter();
      final generatedPdfFile = await htmlToPdfConverter.convertHtmlToPdf(
        html: htmlContent,
        targetDirectory: targetPath,
        targetName: fileName,
        pageSize: PdfPageSize.a4,
      );

      // Share the generated PDF
      if (generatedPdfFile.existsSync()) {
        final filePath = generatedPdfFile.path;
        if (filePath.isNotEmpty) {
          final params = share_plus.ShareParams(
            files: [XFile(filePath, mimeType: 'application/pdf')],
            subject: 'Invoice $invoiceNumber',
          );
          final result = await share_plus.SharePlus.instance.share(params);

          if (context.mounted) {
            if (result.status != share_plus.ShareResultStatus.dismissed) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('PDF shared successfully')),
              );
            }
          }
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Invalid PDF file path')),
            );
          }
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('PDF file not found')));
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error generating PDF: $e')));
      }
    }
  }

  Widget _buildBreakdownTable() {
    final sessionFee = double.parse(invoice.amount) / 1.19;
    final tax = double.parse(invoice.amount) - sessionFee;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          // Header
          Container(
            color: Colors.grey.shade100,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
                SizedBox(
                  width: 120,
                  child: Text(
                    'Amount',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Session Fee Row
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Expanded(
                  child: Text('Session Fee', style: TextStyle(fontSize: 12)),
                ),
                SizedBox(
                  width: 120,
                  child: Text(
                    'EUR ${sessionFee.toStringAsFixed(2)}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: Colors.grey.shade300),
          // Tax Row
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Expanded(
                  child: Text('Tax (19%)', style: TextStyle(fontSize: 12)),
                ),
                SizedBox(
                  width: 120,
                  child: Text(
                    'EUR ${tax.toStringAsFixed(2)}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: Colors.grey.shade300),
          // Total Row
          Container(
            color: Colors.grey.shade100,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'TOTAL',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  width: 120,
                  child: Text(
                    'EUR ${invoice.amount}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _buildBreakdownTableHTML() {
    final sessionFee = double.parse(invoice.amount) / 1.19;
    final tax = double.parse(invoice.amount) - sessionFee;

    return '''
      <table style="width: 100%; border-collapse: collapse; margin-bottom: 30px;">
        <tr>
          <th style="background-color: #f0f0f0; border: 1px solid #ddd; padding: 10px; text-align: left; font-weight: bold; font-size: 12px;">Description</th>
          <th style="background-color: #f0f0f0; border: 1px solid #ddd; padding: 10px; text-align: right; font-weight: bold; font-size: 12px;">Amount</th>
        </tr>
        <tr>
          <td style="border: 1px solid #ddd; padding: 10px; font-size: 12px;">Session Fee</td>
          <td style="border: 1px solid #ddd; padding: 10px; text-align: right; font-size: 12px;">EUR ${sessionFee.toStringAsFixed(2)}</td>
        </tr>
        <tr>
          <td style="border: 1px solid #ddd; padding: 10px; font-size: 12px;">Tax (19%)</td>
          <td style="border: 1px solid #ddd; padding: 10px; text-align: right; font-size: 12px;">EUR ${tax.toStringAsFixed(2)}</td>
        </tr>
        <tr style="background-color: #f0f0f0; font-weight: bold;">
          <td style="border: 1px solid #ddd; padding: 10px; font-size: 12px;"><strong>TOTAL</strong></td>
          <td style="border: 1px solid #ddd; padding: 10px; text-align: right; font-size: 12px;"><strong>EUR ${invoice.amount}</strong></td>
        </tr>
      </table>
    ''';
  }

  String _buildInvoiceHTMLWithoutTable() {
    final invoiceNumber = invoice.id
        .substring(invoice.id.length - 8)
        .toUpperCase();

    return '''
    <!DOCTYPE html>
    <html>
    <head>
      <meta charset="UTF-8">
      <style>
        body {
          font-family: Arial, sans-serif;
          margin: 20px;
          color: #333;
        }
        .header {
          margin-bottom: 30px;
        }
        .header h1 {
          margin: 0;
          font-size: 32px;
          color: #1F4866;
        }
        .header p {
          margin: 5px 0 0 0;
          color: #666;
        }
        .from-to {
          display: flex;
          margin-bottom: 30px;
          gap: 40px;
        }
        .section {
          flex: 1;
        }
        .section h3 {
          margin: 0 0 10px 0;
          font-size: 12px;
          color: #666;
          font-weight: bold;
        }
        .section p {
          margin: 5px 0;
          font-size: 14px;
        }
        .invoice-details {
          display: flex;
          justify-content: space-between;
          margin-bottom: 30px;
        }
        .details-left {
          flex: 1;
        }
        .details-right {
          text-align: right;
        }
        .detail-item {
          margin-bottom: 15px;
        }
        .detail-label {
          font-size: 11px;
          color: #666;
          margin-bottom: 3px;
        }
        .detail-value {
          font-size: 13px;
          font-weight: bold;
        }
        .amount-value {
          font-size: 28px;
          color: #2ecc71;
          font-weight: bold;
        }
        .payment-info {
          background-color: #f9f9f9;
          padding: 15px;
          border-radius: 5px;
          margin-bottom: 30px;
        }
        .payment-info h3 {
          margin: 0 0 10px 0;
          font-size: 12px;
          font-weight: bold;
          color: #666;
        }
        .payment-content {
          font-size: 13px;
          line-height: 1.6;
        }
        .bank-details {
          margin-bottom: 30px;
        }
        .bank-details h3 {
          margin: 0 0 10px 0;
          font-size: 12px;
          font-weight: bold;
          color: #666;
        }
        .bank-item {
          font-size: 12px;
          margin-bottom: 5px;
        }
        .status {
          border: 2px solid ${invoice.displayStatus == 'Paid' ? '#2ecc71' : '#e74c3c'};
          padding: 10px;
          border-radius: 5px;
          color: ${invoice.displayStatus == 'Paid' ? '#2ecc71' : '#e74c3c'};
          font-weight: bold;
        }
      </style>
    </head>
    <body>
      <div class="logo-section">
        <div>
          <h1 style="margin: 0; font-size: 32px; color: #1F4866;">INVOICE</h1>
          <p style="margin: 5px 0 0 0; color: #666;">Professional Training Invoice</p>
        </div>
      </div>

      <div class="from-to">
        <div class="section">
          <h3>FROM</h3>
          <p><strong>${invoice.coach.firstName} ${invoice.coach.lastName}</strong></p>
          <p>${invoice.coach.email}</p>
        </div>
        <div class="section">
          <h3>BILL TO</h3>
          <p><strong>${invoice.studentName}</strong></p>
          <p>${invoice.student.email}</p>
        </div>
      </div>

      <div class="invoice-details">
        <div class="details-left">
          <div class="detail-item">
            <div class="detail-label">Invoice #</div>
            <div class="detail-value">$invoiceNumber</div>
          </div>
          <div class="detail-item">
            <div class="detail-label">Date</div>
            <div class="detail-value">${invoice.formattedDate}</div>
          </div>
          <div class="detail-item">
            <div class="detail-label">Time</div>
            <div class="detail-value">${invoice.formattedTime}</div>
          </div>
        </div>
        <div class="details-right">
          <div class="detail-label">AMOUNT</div>
          <div class="amount-value">EUR ${invoice.amount}</div>
        </div>
      </div>

      ${_buildBreakdownTableHTML()}

      ${userData?.paymentInfo != null && (userData?.paymentInfo ?? '').isNotEmpty ? '''
      <div class="payment-info">
        <h3>PAYMENT INFORMATION</h3>
        <div class="payment-content">
          ${userData!.paymentInfo}
        </div>
      </div>
      ''' : ''}

      <div class="bank-details">
        <h3>BANK DETAILS</h3>
        <div class="bank-item">Account Holder: ${invoice.coach.firstName} ${invoice.coach.lastName}</div>
        <div class="bank-item">Bank: ${userData?.bankCode ?? 'Postbank'}</div>
        <div class="bank-item">Account: ${userData?.bankAccountNumber ?? 'N/A'}</div>
        <div class="bank-item">IBAN: ${userData?.iban ?? 'N/A'}</div>
        <div class="bank-item">BIC: ${userData?.bic ?? 'N/A'}</div>
      </div>

      <div class="status">
        Status: ${invoice.displayStatus}
      </div>
    </body>
    </html>
    ''';
  }
}
