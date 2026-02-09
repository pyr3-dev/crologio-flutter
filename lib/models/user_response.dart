import 'package:crologio/export.dart';

part 'user_response.freezed.dart';
part 'user_response.g.dart';

@freezed
class UserResponse with _$UserResponse {
  const factory UserResponse({
    required String id,
    String? firstName,
    String? lastName,
    String? email,
    String? postalCode,
    String? houseNumber,
    String? country,
    String? city,
    String? street,
    String? password,
    String? phoneNumber,
    required String role,
    String? resetPasswordToken,
    String? resetPasswordExpires,
    String? taxId,
    String? trainingDay,
    String? trainingTime,
    String? trainingColor,
    String? price,
    bool? useTax,
    String? invoiceLogoUrl,
    String? profilePictureUrl,
    String? bankAccountNumber,
    String? bankCode,
    String? iban,
    String? bic,
    String? paymentInfo,
    String? subscriptionType,
    String? subscriptionStatus,
    String? subscriptionExpiresAt,
    String? subscriptionStartedAt,
    String? paypalOrderId,
    String? billingPeriod,
    String? associationName,
    String? associationDescription,
    bool? pendingRegistration,
    String? createdAt,
    String? updatedAt,
    String? contactEmail,
    String? aboutMe,
    String? dtbId,
    String? performanceVal,
    List<String>? specialties,
    bool? emailConfirmed,
    String? coachingLevel,
    int? summerMembershipPrice,
    int? winterBookingPercentage,
    int? winterBookingPrice,
    String? winterEndDate,
    String? winterStartDate,
    String? currentSeason,
    String? membershipId,
    @Default([]) List<ClubAssignment> clubAssignmentsAsUser,
  }) = _UserResponse;

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}

@freezed
class ClubAssignment with _$ClubAssignment {
  const factory ClubAssignment({required Club club}) = _ClubAssignment;

  factory ClubAssignment.fromJson(Map<String, dynamic> json) =>
      _$ClubAssignmentFromJson(json);
}

@freezed
class Club with _$Club {
  const factory Club({required String id, String? associationName}) = _Club;

  factory Club.fromJson(Map<String, dynamic> json) => _$ClubFromJson(json);
}

// Extension methods for computed properties
extension UserResponseExtension on UserResponse {
  String get fullName => '${firstName ?? ""} ${lastName ?? ""}'.trim();

  String get displayAddress {
    final parts = [
      street,
      houseNumber,
      postalCode,
      city,
    ].where((part) => part != null && part.isNotEmpty).toList();

    return parts.join(', ');
  }

  String get bankInfo =>
      iban?.isNotEmpty == true ? iban! : bankAccountNumber ?? 'N/A';

  String get finalInvoiceLogoUrl => invoiceLogoUrl?.isNotEmpty == true
      ? '${AppConstants.s3InvoiceLogoUrl}$invoiceLogoUrl'
      : '';
}
