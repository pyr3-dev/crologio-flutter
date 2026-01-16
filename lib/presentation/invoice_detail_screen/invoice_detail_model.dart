class InvoiceDetailModel {
  final String coachName;
  final String coachRole;
  final String coachEmail;
  final String coachAddress;

  final String studentName;
  final String studentRole;
  final String studentEmail;
  final String studentAddress;

  final String invoiceId;
  final String date;
  final String time;
  final double amount;
  final double sessionFee;
  final double tax;
  final String status;

  InvoiceDetailModel({
    required this.coachName,
    required this.coachRole,
    required this.coachEmail,
    required this.coachAddress,
    required this.studentName,
    required this.studentRole,
    required this.studentEmail,
    required this.studentAddress,
    required this.invoiceId,
    required this.date,
    required this.time,
    required this.amount,
    required this.sessionFee,
    required this.tax,
    required this.status,
  });
}
