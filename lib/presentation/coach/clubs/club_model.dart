import 'package:crologio/models/club_response.dart';

class ClubUIModel {
  static const String defaultImageMarker = 'asset://person';

  final String id;
  final String title;
  final String description;
  final String location;
  final String houseNumber;
  final String city;
  final String street;
  final String price;
  final String clubLevel;
  final String? imageUrl;
  final String? coachingLevel;
  final List<String> specialties;
  final double? summerMembershipPrice;

  ClubUIModel({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.houseNumber,
    required this.city,
    required this.street,
    required this.price,
    required this.clubLevel,
    required this.imageUrl,
    this.coachingLevel,
    this.specialties = const [],
    this.summerMembershipPrice,
  });

  /// Factory constructor from ClubResponse
  factory ClubUIModel.fromClubResponse(ClubResponse club) {
    return ClubUIModel(
      id: club.id,
      title: club.displayName,
      description:
          club.associationDescription ?? club.aboutMe ?? 'No description',
      location: club.displayLocation,
      houseNumber: club.houseNumber ?? '',
      city: club.city ?? '',
      street: club.street ?? '',
      price: club.displayPrice,
      clubLevel: club.clubLevel,
      imageUrl: club.profilePictureUrl,
      coachingLevel: club.coachingLevel,
      specialties: club.specialties,
      summerMembershipPrice: club.summerMembershipPrice,
    );
  }
}
