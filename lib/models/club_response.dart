// ignore_for_file: invalid_annotation_target

import '../export.dart';

part 'club_response.freezed.dart';
part 'club_response.g.dart';

@freezed
class ClubResponse with _$ClubResponse {
  const factory ClubResponse({
    required String id,
    String? firstName,
    String? lastName,
    required String email,
    String? postalCode,
    String? houseNumber,
    required String country,
    String? city,
    String? street,
    String? phoneNumber,
    required String role,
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
    double? summerMembershipPrice,
    double? winterBookingPercentage,
    double? winterBookingPrice,
    DateTime? winterEndDate,
    DateTime? winterStartDate,
    String? currentSeason,
    String? membershipId,
  }) = _ClubResponse;

  factory ClubResponse.fromJson(Map<String, dynamic> json) =>
      _$ClubResponseFromJson(json);
}

extension ClubResponseExtension on ClubResponse {
  String get displayName => associationName ?? email;

  String get displayLocation {
    final parts = <String>[];
    if (city != null && city!.isNotEmpty) parts.add(city!);
    if (street != null && street!.isNotEmpty) parts.add(street!);
    if (houseNumber != null && houseNumber!.isNotEmpty) parts.add(houseNumber!);
    return parts.isNotEmpty ? parts.join(', ') : 'Location not specified';
  }

  String get displayPrice =>
      winterBookingPrice != null ? '$winterBookingPrice / booking' : 'N/A';

  /// Determine club level based on coachingLevel
  String get clubLevel {
    if (coachingLevel?.contains('Professional') ?? false) {
      return 'Professional';
    }
    if (coachingLevel?.contains('Semi-Pro') ?? false) {
      return 'Semi-Pro';
    }
    return 'Amateur';
  }

  /// Check if club matches search query
  bool matchesSearch(String query) {
    if (query.isEmpty) return true;
    final q = query.toLowerCase();
    return (associationName?.toLowerCase().contains(q) ?? false) ||
        (city?.toLowerCase().contains(q) ?? false) ||
        (street?.toLowerCase().contains(q) ?? false);
  }

  /// Check if club matches filter
  bool matchesFilter(String filter) {
    if (filter == 'All') return true;
    return clubLevel == filter;
  }
}
