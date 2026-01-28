class InvoiceModel {
  final String name;
  final String date;
  final String time;
  final int amount;
  final String status; // Sent / Unpaid / Paid
  final String avatar;

  const InvoiceModel({
    required this.name,
    required this.date,
    required this.time,
    required this.amount,
    required this.status,
    required this.avatar,
  });
}
