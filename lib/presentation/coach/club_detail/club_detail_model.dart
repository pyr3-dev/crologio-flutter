class ClubDetailModel {
  final String name;
  final String description;
  final String location;
  final String priceRange;
  final String membersRange;
  final String avatar;
  final List<String> courts;

  ClubDetailModel({
    required this.name,
    required this.description,
    required this.location,
    required this.priceRange,
    required this.membersRange,
    required this.avatar,
    required this.courts,
  });
}
