// lib/data/models/login_response.dart

import 'package:app_core_utils/app_core_utils.dart';

part 'login_response.freezed.dart';
part 'login_response.g.dart';

@freezed
class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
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

    required String role, // 👈 "coach" | "student"

    String? resetPasswordToken,
    String? resetPasswordExpires,

    String? taxId,
    String? trainingDay,
    String? trainingTime,
    String? trainingColor,
    String? price,

    @Default(false) bool useTax,

    String? invoiceLogoUrl,
    String? profilePictureUrl,

    String? bankAccountNumber,
    String? bankCode,
    String? iban,
    String? bic,
    String? paymentInfo,

    String? subscriptionType,
    String? subscriptionStatus,
    DateTime? subscriptionExpiresAt,
    DateTime? subscriptionStartedAt,

    String? paypalOrderId,
    String? billingPeriod,

    String? associationName,
    String? associationDescription,

    @Default(false) bool pendingRegistration,

    DateTime? createdAt,
    DateTime? updatedAt,

    String? contactEmail,
    String? aboutMe,
    String? dtbId,

    String? performanceVal,

    @Default([]) List<String> specialties,

    @Default(false) bool emailConfirmed,

    String? coachingLevel,

    int? summerMembershipPrice,
    int? winterBookingPercentage,
    int? winterBookingPrice,

    DateTime? winterEndDate,
    DateTime? winterStartDate,

    String? currentSeason,
    String? membershipId,

    @Default([]) List<ClubAssignment> clubAssignmentsAsUser,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
class ClubAssignment with _$ClubAssignment {
  const factory ClubAssignment({required Club club}) = _ClubAssignment;

  factory ClubAssignment.fromJson(Map<String, dynamic> json) =>
      _$ClubAssignmentFromJson(json);
}

@freezed
class Club with _$Club {
  const factory Club({required String id, required String associationName}) =
      _Club;

  factory Club.fromJson(Map<String, dynamic> json) => _$ClubFromJson(json);
}
