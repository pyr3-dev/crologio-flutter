// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceResponseImpl _$$InvoiceResponseImplFromJson(
  Map<String, dynamic> json,
) => _$InvoiceResponseImpl(
  id: json['id'] as String,
  coachId: json['coachId'] as String,
  studentId: json['studentId'] as String,
  amount: json['amount'] as String,
  currency: json['currency'] as String,
  useTax: json['useTax'] as bool,
  status: json['status'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  date: DateTime.parse(json['date'] as String),
  emailSentDate: json['emailSentDate'] == null
      ? null
      : DateTime.parse(json['emailSentDate'] as String),
  invoicePaidDate: json['invoicePaidDate'] == null
      ? null
      : DateTime.parse(json['invoicePaidDate'] as String),
  scheduleId: json['scheduleId'] as String,
  student: StudentInfo.fromJson(json['student'] as Map<String, dynamic>),
  coach: CoachInfo.fromJson(json['coach'] as Map<String, dynamic>),
  schedule: ScheduleInfo.fromJson(json['schedule'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$InvoiceResponseImplToJson(
  _$InvoiceResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'coachId': instance.coachId,
  'studentId': instance.studentId,
  'amount': instance.amount,
  'currency': instance.currency,
  'useTax': instance.useTax,
  'status': instance.status,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'date': instance.date.toIso8601String(),
  'emailSentDate': instance.emailSentDate?.toIso8601String(),
  'invoicePaidDate': instance.invoicePaidDate?.toIso8601String(),
  'scheduleId': instance.scheduleId,
  'student': instance.student,
  'coach': instance.coach,
  'schedule': instance.schedule,
};

_$StudentInfoImpl _$$StudentInfoImplFromJson(Map<String, dynamic> json) =>
    _$StudentInfoImpl(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      postalCode: json['postalCode'] as String?,
      houseNumber: json['houseNumber'] as String?,
      country: json['country'] as String?,
      city: json['city'] as String?,
      street: json['street'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      taxId: json['taxId'] as String?,
      invoiceLogoUrl: json['invoiceLogoUrl'] as String?,
      profilePictureUrl: json['profilePictureUrl'] as String?,
      bankAccountNumber: json['bankAccountNumber'] as String?,
      bankCode: json['bankCode'] as String?,
      iban: json['iban'] as String?,
      bic: json['bic'] as String?,
      paymentInfo: json['paymentInfo'] as String?,
    );

Map<String, dynamic> _$$StudentInfoImplToJson(_$StudentInfoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'postalCode': instance.postalCode,
      'houseNumber': instance.houseNumber,
      'country': instance.country,
      'city': instance.city,
      'street': instance.street,
      'phoneNumber': instance.phoneNumber,
      'taxId': instance.taxId,
      'invoiceLogoUrl': instance.invoiceLogoUrl,
      'profilePictureUrl': instance.profilePictureUrl,
      'bankAccountNumber': instance.bankAccountNumber,
      'bankCode': instance.bankCode,
      'iban': instance.iban,
      'bic': instance.bic,
      'paymentInfo': instance.paymentInfo,
    };

_$CoachInfoImpl _$$CoachInfoImplFromJson(Map<String, dynamic> json) =>
    _$CoachInfoImpl(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      postalCode: json['postalCode'] as String?,
      houseNumber: json['houseNumber'] as String?,
      country: json['country'] as String?,
      city: json['city'] as String?,
      street: json['street'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      taxId: json['taxId'] as String?,
      invoiceLogoUrl: json['invoiceLogoUrl'] as String?,
      profilePictureUrl: json['profilePictureUrl'] as String?,
      bankAccountNumber: json['bankAccountNumber'] as String?,
      bankCode: json['bankCode'] as String?,
      iban: json['iban'] as String?,
      bic: json['bic'] as String?,
      paymentInfo: json['paymentInfo'] as String?,
    );

Map<String, dynamic> _$$CoachInfoImplToJson(_$CoachInfoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'postalCode': instance.postalCode,
      'houseNumber': instance.houseNumber,
      'country': instance.country,
      'city': instance.city,
      'street': instance.street,
      'phoneNumber': instance.phoneNumber,
      'taxId': instance.taxId,
      'invoiceLogoUrl': instance.invoiceLogoUrl,
      'profilePictureUrl': instance.profilePictureUrl,
      'bankAccountNumber': instance.bankAccountNumber,
      'bankCode': instance.bankCode,
      'iban': instance.iban,
      'bic': instance.bic,
      'paymentInfo': instance.paymentInfo,
    };

_$ScheduleInfoImpl _$$ScheduleInfoImplFromJson(Map<String, dynamic> json) =>
    _$ScheduleInfoImpl(
      id: json['id'] as String,
      coachId: json['coachId'] as String,
      studentId: json['studentId'] as String,
      scheduledAt: DateTime.parse(json['scheduledAt'] as String),
      dayOfWeek: (json['dayOfWeek'] as num).toInt(),
      hourDecimal: json['hourDecimal'] as String,
      groupId: json['groupId'] as String?,
      color: json['color'] as String?,
      sessionType: json['sessionType'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ScheduleInfoImplToJson(_$ScheduleInfoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'coachId': instance.coachId,
      'studentId': instance.studentId,
      'scheduledAt': instance.scheduledAt.toIso8601String(),
      'dayOfWeek': instance.dayOfWeek,
      'hourDecimal': instance.hourDecimal,
      'groupId': instance.groupId,
      'color': instance.color,
      'sessionType': instance.sessionType,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
