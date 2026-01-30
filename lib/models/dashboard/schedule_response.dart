// lib/models/schedule_response.dart

// ignore_for_file: invalid_annotation_target

import '../../export.dart';

part 'schedule_response.freezed.dart';
part 'schedule_response.g.dart';

@freezed
class ScheduleResponse with _$ScheduleResponse {
  const factory ScheduleResponse({
    required String id,
    required String coachId,
    String? studentId,
    String? groupId,
    required DateTime scheduledAt,
    int? dayOfWeek,
    @JsonKey(readValue: _readDouble) required double hourDecimal,
    String? color,
    required String sessionType, // 'individual' or 'group'
    DateTime? createdAt,
    DateTime? updatedAt,
    Student? student,
    Group? group,
    Invoice? invoice,
  }) = _ScheduleResponse;

  factory ScheduleResponse.fromJson(Map<String, dynamic> json) =>
      _$ScheduleResponseFromJson(json);
}

// Global helper for any potential string-numbers from your API
double _readDouble(Map json, String key) {
  final value = json[key];
  if (value == null) return 0.0;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString()) ?? 0.0;
}

@freezed
class Student with _$Student {
  const factory Student({
    required String id,
    required String firstName,
    required String lastName,
    String? email,
    String? trainingColor,
  }) = _Student;

  factory Student.fromJson(Map<String, dynamic> json) =>
      _$StudentFromJson(json);
}

@freezed
class Group with _$Group {
  const factory Group({
    required String id,
    required String coachId,
    required String name,
    String? description,
    String? color,
    double? defaultSessionLength,
    required double defaultPrice,
    required bool isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Group;

  factory Group.fromJson(Map<String, dynamic> json) => _$GroupFromJson(json);
}

@freezed
class Invoice with _$Invoice {
  const factory Invoice({
    required String id,
    required String coachId,
    required String studentId,
    required String scheduleId,
    DateTime? date,
    required String currency,
    required String amount,
    required bool useTax,
    required String status, // 'unpaid', 'paid', 'email_sent'
    DateTime? invoicePaidDate,
    DateTime? emailSentDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, dynamic> json) =>
      _$InvoiceFromJson(json);
}

@freezed
class Vacation with _$Vacation {
  const factory Vacation({
    required String id,
    required String coachId,
    required DateTime startDate,
    required DateTime endDate,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Vacation;

  factory Vacation.fromJson(Map<String, dynamic> json) =>
      _$VacationFromJson(json);
}

@freezed
class FreetimeSlot with _$FreetimeSlot {
  const factory FreetimeSlot({
    required String id,
    required String coachId,
    required DateTime date,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _FreetimeSlot;

  factory FreetimeSlot.fromJson(Map<String, dynamic> json) =>
      _$FreetimeSlotFromJson(json);
}

@freezed
class DashboardStats with _$DashboardStats {
  const factory DashboardStats({
    required double monthlyIncome,
    required double weeklyPrice,
    required double totalPaid,
    required double totalUnpaid,
  }) = _DashboardStats;

  factory DashboardStats.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsFromJson(json);
}
