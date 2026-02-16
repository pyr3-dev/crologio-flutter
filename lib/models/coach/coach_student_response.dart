// ignore_for_file: invalid_annotation_target

import '../../export.dart';

part 'coach_student_response.freezed.dart';
part 'coach_student_response.g.dart';

@freezed
class CoachStudent with _$CoachStudent {
  const factory CoachStudent({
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
    @Default(false) bool pendingRegistration,
    DateTime? createdAt,
    DateTime? updatedAt,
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
  }) = _CoachStudent;

  factory CoachStudent.fromJson(Map<String, dynamic> json) =>
      _$CoachStudentFromJson(json);
}

extension CoachStudentExtension on CoachStudent {
  String get fullName => '$firstName $lastName';

  Color get studentColor {
    if (trainingColor == null || trainingColor!.isEmpty) {
      return const Color(0xFFF7931E);
    }
    try {
      return Color(int.parse(trainingColor!.replaceFirst('#', '0xFF')));
    } catch (e) {
      return const Color(0xFFF7931E);
    }
  }

  String? get fullProfilePictureUrl {
    return profilePictureUrl != null
        ? AppConstants.s3AvatarUrl + profilePictureUrl!
        : null;
  }
}

@freezed
class StudentData with _$StudentData {
  const factory StudentData({
    required String studentId,
    @Default(0) int totalHours,
    DateTime? closestTrainingDate,
  }) = _StudentData;

  factory StudentData.fromJson(Map<String, dynamic> json) =>
      _$StudentDataFromJson(json);
}

@freezed
class CoachGroup with _$CoachGroup {
  const factory CoachGroup({
    required String id,
    required String coachId,
    required String name,
    String? description,
    String? color,
    double? defaultSessionLength,
    double? defaultPrice,
    @Default(true) bool isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    @Default([]) List<GroupMember> members,
    @Default([]) List<GroupSchedule> schedules,
    GroupCoach? coach,
  }) = _CoachGroup;

  factory CoachGroup.fromJson(Map<String, dynamic> json) =>
      _$CoachGroupFromJson(json);
}

extension CoachGroupExtension on CoachGroup {
  Color get groupColor {
    if (color == null || color!.isEmpty) {
      return const Color(0xFFA9A4FF);
    }
    try {
      return Color(int.parse(color!.replaceFirst('#', '0xFF')));
    } catch (e) {
      return const Color(0xFFA9A4FF);
    }
  }

  DateTime? get closestSchedule {
    if (schedules.isEmpty) return null;
    final now = DateTime.now();
    final futureSchedules =
        schedules.where((s) => s.scheduledAt.isAfter(now)).toList()
          ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
    return futureSchedules.isNotEmpty
        ? futureSchedules.first.scheduledAt
        : null;
  }
}

@freezed
class GroupMember with _$GroupMember {
  const factory GroupMember({required GroupStudent student}) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);
}

@freezed
class GroupStudent with _$GroupStudent {
  const factory GroupStudent({
    required String id,
    required String firstName,
    required String lastName,
    String? trainingColor,
  }) = _GroupStudent;

  factory GroupStudent.fromJson(Map<String, dynamic> json) =>
      _$GroupStudentFromJson(json);
}

extension GroupStudentExtension on GroupStudent {
  String get fullName => '$firstName $lastName';

  Color get studentColor {
    if (trainingColor == null || trainingColor!.isEmpty) {
      return const Color(0xFFF7931E);
    }
    try {
      return Color(int.parse(trainingColor!.replaceFirst('#', '0xFF')));
    } catch (e) {
      return const Color(0xFFF7931E);
    }
  }
}

@freezed
class GroupSchedule with _$GroupSchedule {
  const factory GroupSchedule({
    required String id,
    String? color,
    required DateTime scheduledAt,
  }) = _GroupSchedule;

  factory GroupSchedule.fromJson(Map<String, dynamic> json) =>
      _$GroupScheduleFromJson(json);
}

@freezed
class GroupCoach with _$GroupCoach {
  const factory GroupCoach({
    required String id,
    required String firstName,
    required String lastName,
    String? trainingColor,
  }) = _GroupCoach;

  factory GroupCoach.fromJson(Map<String, dynamic> json) =>
      _$GroupCoachFromJson(json);
}
