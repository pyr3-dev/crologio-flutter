// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginResponseImpl _$$LoginResponseImplFromJson(Map<String, dynamic> json) =>
    _$LoginResponseImpl(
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
      resetPasswordToken: json['resetPasswordToken'] as String?,
      resetPasswordExpires: json['resetPasswordExpires'] as String?,
      taxId: json['taxId'] as String?,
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
      paypalOrderId: json['paypalOrderId'] as String?,
      billingPeriod: json['billingPeriod'] as String?,
      associationName: json['associationName'] as String?,
      associationDescription: json['associationDescription'] as String?,
      pendingRegistration: json['pendingRegistration'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      contactEmail: json['contactEmail'] as String?,
      aboutMe: json['aboutMe'] as String?,
      dtbId: json['dtbId'] as String?,
      performanceVal: json['performanceVal'] as String?,
      specialties:
          (json['specialties'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      emailConfirmed: json['emailConfirmed'] as bool? ?? false,
      coachingLevel: json['coachingLevel'] as String?,
      summerMembershipPrice: (json['summerMembershipPrice'] as num?)?.toInt(),
      winterBookingPercentage: (json['winterBookingPercentage'] as num?)
          ?.toInt(),
      winterBookingPrice: (json['winterBookingPrice'] as num?)?.toInt(),
      winterEndDate: json['winterEndDate'] == null
          ? null
          : DateTime.parse(json['winterEndDate'] as String),
      winterStartDate: json['winterStartDate'] == null
          ? null
          : DateTime.parse(json['winterStartDate'] as String),
      currentSeason: json['currentSeason'] as String?,
      membershipId: json['membershipId'] as String?,
      clubAssignmentsAsUser:
          (json['clubAssignmentsAsUser'] as List<dynamic>?)
              ?.map((e) => ClubAssignment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$LoginResponseImplToJson(
  _$LoginResponseImpl instance,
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
  'resetPasswordToken': instance.resetPasswordToken,
  'resetPasswordExpires': instance.resetPasswordExpires,
  'taxId': instance.taxId,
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
  'paypalOrderId': instance.paypalOrderId,
  'billingPeriod': instance.billingPeriod,
  'associationName': instance.associationName,
  'associationDescription': instance.associationDescription,
  'pendingRegistration': instance.pendingRegistration,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'contactEmail': instance.contactEmail,
  'aboutMe': instance.aboutMe,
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
  'clubAssignmentsAsUser': instance.clubAssignmentsAsUser,
};

_$ClubAssignmentImpl _$$ClubAssignmentImplFromJson(Map<String, dynamic> json) =>
    _$ClubAssignmentImpl(
      club: Club.fromJson(json['club'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ClubAssignmentImplToJson(
  _$ClubAssignmentImpl instance,
) => <String, dynamic>{'club': instance.club};

_$ClubImpl _$$ClubImplFromJson(Map<String, dynamic> json) => _$ClubImpl(
  id: json['id'] as String,
  associationName: json['associationName'] as String,
);

Map<String, dynamic> _$$ClubImplToJson(_$ClubImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'associationName': instance.associationName,
    };
