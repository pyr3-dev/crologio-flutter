import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_response.freezed.dart';
part 'invoice_response.g.dart';

@freezed
class InvoiceResponse with _$InvoiceResponse {
  const factory InvoiceResponse({
    required String id,
    required String coachId,
    required String studentId,
    required String amount,
    required String currency,
    required bool useTax,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
    required DateTime date,
    DateTime? emailSentDate,
    DateTime? invoicePaidDate,
    required String scheduleId,
    required StudentInfo student,
    required CoachInfo coach,
    required ScheduleInfo schedule,
  }) = _InvoiceResponse;

  factory InvoiceResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceResponseFromJson(json);
}

@freezed
class StudentInfo with _$StudentInfo {
  const factory StudentInfo({
    required String id,
    required String firstName,
    required String lastName,
    required String email,
    String? postalCode,
    String? houseNumber,
    String? country,
    String? city,
    String? street,
    String? phoneNumber,
    String? taxId,
    String? invoiceLogoUrl,
    String? profilePictureUrl,
    String? bankAccountNumber,
    String? bankCode,
    String? iban,
    String? bic,
    String? paymentInfo,
  }) = _StudentInfo;

  factory StudentInfo.fromJson(Map<String, dynamic> json) =>
      _$StudentInfoFromJson(json);
}

@freezed
class CoachInfo with _$CoachInfo {
  const factory CoachInfo({
    required String id,
    required String firstName,
    required String lastName,
    required String email,
    String? postalCode,
    String? houseNumber,
    String? country,
    String? city,
    String? street,
    String? phoneNumber,
    String? taxId,
    String? invoiceLogoUrl,
    String? profilePictureUrl,
    String? bankAccountNumber,
    String? bankCode,
    String? iban,
    String? bic,
    String? paymentInfo,
  }) = _CoachInfo;

  factory CoachInfo.fromJson(Map<String, dynamic> json) =>
      _$CoachInfoFromJson(json);
}

@freezed
class ScheduleInfo with _$ScheduleInfo {
  const factory ScheduleInfo({
    required String id,
    required String coachId,
    required String studentId,
    required DateTime scheduledAt,
    required int dayOfWeek,
    required String hourDecimal,
    String? groupId,
    String? color,
    String? sessionType,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ScheduleInfo;

  factory ScheduleInfo.fromJson(Map<String, dynamic> json) =>
      _$ScheduleInfoFromJson(json);
}

// Extension methods for computed properties
extension InvoiceResponseExtension on InvoiceResponse {
  String get studentName => '${student.firstName} ${student.lastName}';

  String get displayStatus {
    switch (status.toLowerCase()) {
      case 'paid':
        return 'Paid';
      case 'unpaid':
        return 'Unpaid';
      case 'email_sent':
        return 'Sent';
      default:
        return status;
    }
  }

  String get formattedDate => _formatDate(date);

  String get formattedTime => _formatTime(date);

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _formatTime(DateTime date) {
    final localDate = date.toLocal();
    final hour = localDate.hour;
    final minute = localDate.minute.toString().padLeft(2, '0');

    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = (hour % 12 == 0 ? 12 : hour % 12);

    return '$displayHour:$minute $period';
  }
}
