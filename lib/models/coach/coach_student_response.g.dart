// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach_student_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CoachStudentImpl _$$CoachStudentImplFromJson(Map<String, dynamic> json) =>
    _$CoachStudentImpl(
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
      role: json['role'] as String,
      trainingDay: json['trainingDay'] as String?,
      trainingTime: json['trainingTime'] as String?,
      trainingColor: json['trainingColor'] as String?,
      price: json['price'] as String?,
      useTax: json['useTax'] as bool? ?? false,
      invoiceLogoUrl: json['invoiceLogoUrl'] as String?,
      profilePictureUrl: json['profilePictureUrl'] as String?,
      bankAccountNumber: json['bankAccountNumber'] as String?,
      bankCode: json['bankCode'] as String?,
      iban: json['iban'] as String?,
      bic: json['bic'] as String?,
      paymentInfo: json['paymentInfo'] as String?,
      subscriptionType: json['subscriptionType'] as String?,
      subscriptionStatus: json['subscriptionStatus'] as String?,
      subscriptionExpiresAt: json['subscriptionExpiresAt'] == null
          ? null
          : DateTime.parse(json['subscriptionExpiresAt'] as String),
      subscriptionStartedAt: json['subscriptionStartedAt'] == null
          ? null
          : DateTime.parse(json['subscriptionStartedAt'] as String),
      pendingRegistration: json['pendingRegistration'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      dtbId: json['dtbId'] as String?,
      performanceVal: json['performanceVal'] as String?,
      specialties:
          (json['specialties'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      emailConfirmed: json['emailConfirmed'] as bool? ?? false,
      coachingLevel: json['coachingLevel'] as String?,
      summerMembershipPrice: (json['summerMembershipPrice'] as num?)
          ?.toDouble(),
      winterBookingPercentage: (json['winterBookingPercentage'] as num?)
          ?.toDouble(),
      winterBookingPrice: (json['winterBookingPrice'] as num?)?.toDouble(),
      winterEndDate: json['winterEndDate'] == null
          ? null
          : DateTime.parse(json['winterEndDate'] as String),
      winterStartDate: json['winterStartDate'] == null
          ? null
          : DateTime.parse(json['winterStartDate'] as String),
      currentSeason: json['currentSeason'] as String?,
      membershipId: json['membershipId'] as String?,
    );

Map<String, dynamic> _$$CoachStudentImplToJson(
  _$CoachStudentImpl instance,
) => <String, dynamic>{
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
  'role': instance.role,
  'trainingDay': instance.trainingDay,
  'trainingTime': instance.trainingTime,
  'trainingColor': instance.trainingColor,
  'price': instance.price,
  'useTax': instance.useTax,
  'invoiceLogoUrl': instance.invoiceLogoUrl,
  'profilePictureUrl': instance.profilePictureUrl,
  'bankAccountNumber': instance.bankAccountNumber,
  'bankCode': instance.bankCode,
  'iban': instance.iban,
  'bic': instance.bic,
  'paymentInfo': instance.paymentInfo,
  'subscriptionType': instance.subscriptionType,
  'subscriptionStatus': instance.subscriptionStatus,
  'subscriptionExpiresAt': instance.subscriptionExpiresAt?.toIso8601String(),
  'subscriptionStartedAt': instance.subscriptionStartedAt?.toIso8601String(),
  'pendingRegistration': instance.pendingRegistration,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'dtbId': instance.dtbId,
  'performanceVal': instance.performanceVal,
  'specialties': instance.specialties,
  'emailConfirmed': instance.emailConfirmed,
  'coachingLevel': instance.coachingLevel,
  'summerMembershipPrice': instance.summerMembershipPrice,
  'winterBookingPercentage': instance.winterBookingPercentage,
  'winterBookingPrice': instance.winterBookingPrice,
  'winterEndDate': instance.winterEndDate?.toIso8601String(),
  'winterStartDate': instance.winterStartDate?.toIso8601String(),
  'currentSeason': instance.currentSeason,
  'membershipId': instance.membershipId,
};

_$StudentDataImpl _$$StudentDataImplFromJson(Map<String, dynamic> json) =>
    _$StudentDataImpl(
      studentId: json['studentId'] as String,
      totalHours: (json['totalHours'] as num?)?.toInt() ?? 0,
      closestTrainingDate: json['closestTrainingDate'] == null
          ? null
          : DateTime.parse(json['closestTrainingDate'] as String),
    );

Map<String, dynamic> _$$StudentDataImplToJson(_$StudentDataImpl instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'totalHours': instance.totalHours,
      'closestTrainingDate': instance.closestTrainingDate?.toIso8601String(),
    };

_$CoachGroupImpl _$$CoachGroupImplFromJson(Map<String, dynamic> json) =>
    _$CoachGroupImpl(
      id: json['id'] as String,
      coachId: json['coachId'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      color: json['color'] as String?,
      defaultSessionLength: (json['defaultSessionLength'] as num?)?.toDouble(),
      defaultPrice: (json['defaultPrice'] as num?)?.toDouble(),
      isActive: json['isActive'] as bool? ?? true,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      members:
          (json['members'] as List<dynamic>?)
              ?.map((e) => GroupMember.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      schedules:
          (json['schedules'] as List<dynamic>?)
              ?.map((e) => GroupSchedule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      coach: json['coach'] == null
          ? null
          : GroupCoach.fromJson(json['coach'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CoachGroupImplToJson(_$CoachGroupImpl instance) =>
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
      'members': instance.members,
      'schedules': instance.schedules,
      'coach': instance.coach,
    };

_$GroupMemberImpl _$$GroupMemberImplFromJson(Map<String, dynamic> json) =>
    _$GroupMemberImpl(
      student: GroupStudent.fromJson(json['student'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GroupMemberImplToJson(_$GroupMemberImpl instance) =>
    <String, dynamic>{'student': instance.student};

_$GroupStudentImpl _$$GroupStudentImplFromJson(Map<String, dynamic> json) =>
    _$GroupStudentImpl(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      trainingColor: json['trainingColor'] as String?,
    );

Map<String, dynamic> _$$GroupStudentImplToJson(_$GroupStudentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'trainingColor': instance.trainingColor,
    };

_$GroupScheduleImpl _$$GroupScheduleImplFromJson(Map<String, dynamic> json) =>
    _$GroupScheduleImpl(
      id: json['id'] as String,
      color: json['color'] as String?,
      scheduledAt: DateTime.parse(json['scheduledAt'] as String),
    );

Map<String, dynamic> _$$GroupScheduleImplToJson(_$GroupScheduleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'color': instance.color,
      'scheduledAt': instance.scheduledAt.toIso8601String(),
    };

_$GroupCoachImpl _$$GroupCoachImplFromJson(Map<String, dynamic> json) =>
    _$GroupCoachImpl(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      trainingColor: json['trainingColor'] as String?,
    );

Map<String, dynamic> _$$GroupCoachImplToJson(_$GroupCoachImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'trainingColor': instance.trainingColor,
    };
