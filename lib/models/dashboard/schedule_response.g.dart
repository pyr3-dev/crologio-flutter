// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScheduleResponseImpl _$$ScheduleResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ScheduleResponseImpl(
  id: json['id'] as String,
  coachId: json['coachId'] as String,
  studentId: json['studentId'] as String?,
  groupId: json['groupId'] as String?,
  scheduledAt: DateTime.parse(json['scheduledAt'] as String),
  dayOfWeek: (json['dayOfWeek'] as num?)?.toInt(),
  hourDecimal: (_readDouble(json, 'hourDecimal') as num).toDouble(),
  color: json['color'] as String?,
  sessionType: json['sessionType'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  student: json['student'] == null
      ? null
      : Student.fromJson(json['student'] as Map<String, dynamic>),
  group: json['group'] == null
      ? null
      : Group.fromJson(json['group'] as Map<String, dynamic>),
  invoice: json['invoice'] == null
      ? null
      : Invoice.fromJson(json['invoice'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$ScheduleResponseImplToJson(
  _$ScheduleResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'coachId': instance.coachId,
  'studentId': instance.studentId,
  'groupId': instance.groupId,
  'scheduledAt': instance.scheduledAt.toIso8601String(),
  'dayOfWeek': instance.dayOfWeek,
  'hourDecimal': instance.hourDecimal,
  'color': instance.color,
  'sessionType': instance.sessionType,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'student': instance.student,
  'group': instance.group,
  'invoice': instance.invoice,
};

_$StudentImpl _$$StudentImplFromJson(Map<String, dynamic> json) =>
    _$StudentImpl(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String?,
      trainingColor: json['trainingColor'] as String?,
    );

Map<String, dynamic> _$$StudentImplToJson(_$StudentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'trainingColor': instance.trainingColor,
    };

_$GroupImpl _$$GroupImplFromJson(Map<String, dynamic> json) => _$GroupImpl(
  id: json['id'] as String,
  coachId: json['coachId'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  color: json['color'] as String?,
  defaultSessionLength: (json['defaultSessionLength'] as num?)?.toDouble(),
  defaultPrice: (json['defaultPrice'] as num).toDouble(),
  isActive: json['isActive'] as bool,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$GroupImplToJson(_$GroupImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'coachId': instance.coachId,
      'name': instance.name,
      'description': instance.description,
      'color': instance.color,
      'defaultSessionLength': instance.defaultSessionLength,
      'defaultPrice': instance.defaultPrice,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$InvoiceImpl _$$InvoiceImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceImpl(
      id: json['id'] as String,
      coachId: json['coachId'] as String,
      studentId: json['studentId'] as String,
      scheduleId: json['scheduleId'] as String,
      date: json['date'] == null
          ? null
          : DateTime.parse(json['date'] as String),
      currency: json['currency'] as String,
      amount: json['amount'] as String,
      useTax: json['useTax'] as bool,
      status: json['status'] as String,
      invoicePaidDate: json['invoicePaidDate'] == null
          ? null
          : DateTime.parse(json['invoicePaidDate'] as String),
      emailSentDate: json['emailSentDate'] == null
          ? null
          : DateTime.parse(json['emailSentDate'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$InvoiceImplToJson(_$InvoiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'coachId': instance.coachId,
      'studentId': instance.studentId,
      'scheduleId': instance.scheduleId,
      'date': instance.date?.toIso8601String(),
      'currency': instance.currency,
      'amount': instance.amount,
      'useTax': instance.useTax,
      'status': instance.status,
      'invoicePaidDate': instance.invoicePaidDate?.toIso8601String(),
      'emailSentDate': instance.emailSentDate?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$VacationImpl _$$VacationImplFromJson(Map<String, dynamic> json) =>
    _$VacationImpl(
      id: json['id'] as String,
      coachId: json['coachId'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      title: json['title'] as String?,
      description: json['description'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$VacationImplToJson(_$VacationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'coachId': instance.coachId,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'title': instance.title,
      'description': instance.description,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$FreetimeSlotImpl _$$FreetimeSlotImplFromJson(Map<String, dynamic> json) =>
    _$FreetimeSlotImpl(
      id: json['id'] as String,
      coachId: json['coachId'] as String,
      date: DateTime.parse(json['date'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$FreetimeSlotImplToJson(_$FreetimeSlotImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'coachId': instance.coachId,
      'date': instance.date.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$DashboardStatsImpl _$$DashboardStatsImplFromJson(Map<String, dynamic> json) =>
    _$DashboardStatsImpl(
      monthlyIncome: (json['monthlyIncome'] as num).toDouble(),
      weeklyPrice: (json['weeklyPrice'] as num).toDouble(),
      totalPaid: (json['totalPaid'] as num).toDouble(),
      totalUnpaid: (json['totalUnpaid'] as num).toDouble(),
    );

Map<String, dynamic> _$$DashboardStatsImplToJson(
  _$DashboardStatsImpl instance,
) => <String, dynamic>{
  'monthlyIncome': instance.monthlyIncome,
  'weeklyPrice': instance.weeklyPrice,
  'totalPaid': instance.totalPaid,
  'totalUnpaid': instance.totalUnpaid,
};
