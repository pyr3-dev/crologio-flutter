// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) {
  return _UserResponse.fromJson(json);
}

/// @nodoc
mixin _$UserResponse {
  String get id => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get postalCode => throw _privateConstructorUsedError;
  String? get houseNumber => throw _privateConstructorUsedError;
  String? get country => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get street => throw _privateConstructorUsedError;
  String? get password => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String? get resetPasswordToken => throw _privateConstructorUsedError;
  String? get resetPasswordExpires => throw _privateConstructorUsedError;
  String? get taxId => throw _privateConstructorUsedError;
  String? get trainingDay => throw _privateConstructorUsedError;
  String? get trainingTime => throw _privateConstructorUsedError;
  String? get trainingColor => throw _privateConstructorUsedError;
  String? get price => throw _privateConstructorUsedError;
  bool? get useTax => throw _privateConstructorUsedError;
  String? get invoiceLogoUrl => throw _privateConstructorUsedError;
  String? get profilePictureUrl => throw _privateConstructorUsedError;
  String? get bankAccountNumber => throw _privateConstructorUsedError;
  String? get bankCode => throw _privateConstructorUsedError;
  String? get iban => throw _privateConstructorUsedError;
  String? get bic => throw _privateConstructorUsedError;
  String? get paymentInfo => throw _privateConstructorUsedError;
  String? get subscriptionType => throw _privateConstructorUsedError;
  String? get subscriptionStatus => throw _privateConstructorUsedError;
  String? get subscriptionExpiresAt => throw _privateConstructorUsedError;
  String? get subscriptionStartedAt => throw _privateConstructorUsedError;
  String? get paypalOrderId => throw _privateConstructorUsedError;
  String? get billingPeriod => throw _privateConstructorUsedError;
  String? get associationName => throw _privateConstructorUsedError;
  String? get associationDescription => throw _privateConstructorUsedError;
  bool? get pendingRegistration => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  String? get contactEmail => throw _privateConstructorUsedError;
  String? get aboutMe => throw _privateConstructorUsedError;
  String? get dtbId => throw _privateConstructorUsedError;
  String? get performanceVal => throw _privateConstructorUsedError;
  List<String>? get specialties => throw _privateConstructorUsedError;
  bool? get emailConfirmed => throw _privateConstructorUsedError;
  String? get coachingLevel => throw _privateConstructorUsedError;
  int? get summerMembershipPrice => throw _privateConstructorUsedError;
  int? get winterBookingPercentage => throw _privateConstructorUsedError;
  int? get winterBookingPrice => throw _privateConstructorUsedError;
  String? get winterEndDate => throw _privateConstructorUsedError;
  String? get winterStartDate => throw _privateConstructorUsedError;
  String? get currentSeason => throw _privateConstructorUsedError;
  String? get membershipId => throw _privateConstructorUsedError;
  List<ClubAssignment> get clubAssignmentsAsUser =>
      throw _privateConstructorUsedError;

  /// Serializes this UserResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserResponseCopyWith<UserResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserResponseCopyWith<$Res> {
  factory $UserResponseCopyWith(
    UserResponse value,
    $Res Function(UserResponse) then,
  ) = _$UserResponseCopyWithImpl<$Res, UserResponse>;
  @useResult
  $Res call({
    String id,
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
    String role,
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
    List<ClubAssignment> clubAssignmentsAsUser,
  });
}

/// @nodoc
class _$UserResponseCopyWithImpl<$Res, $Val extends UserResponse>
    implements $UserResponseCopyWith<$Res> {
  _$UserResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = freezed,
    Object? postalCode = freezed,
    Object? houseNumber = freezed,
    Object? country = freezed,
    Object? city = freezed,
    Object? street = freezed,
    Object? password = freezed,
    Object? phoneNumber = freezed,
    Object? role = null,
    Object? resetPasswordToken = freezed,
    Object? resetPasswordExpires = freezed,
    Object? taxId = freezed,
    Object? trainingDay = freezed,
    Object? trainingTime = freezed,
    Object? trainingColor = freezed,
    Object? price = freezed,
    Object? useTax = freezed,
    Object? invoiceLogoUrl = freezed,
    Object? profilePictureUrl = freezed,
    Object? bankAccountNumber = freezed,
    Object? bankCode = freezed,
    Object? iban = freezed,
    Object? bic = freezed,
    Object? paymentInfo = freezed,
    Object? subscriptionType = freezed,
    Object? subscriptionStatus = freezed,
    Object? subscriptionExpiresAt = freezed,
    Object? subscriptionStartedAt = freezed,
    Object? paypalOrderId = freezed,
    Object? billingPeriod = freezed,
    Object? associationName = freezed,
    Object? associationDescription = freezed,
    Object? pendingRegistration = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? contactEmail = freezed,
    Object? aboutMe = freezed,
    Object? dtbId = freezed,
    Object? performanceVal = freezed,
    Object? specialties = freezed,
    Object? emailConfirmed = freezed,
    Object? coachingLevel = freezed,
    Object? summerMembershipPrice = freezed,
    Object? winterBookingPercentage = freezed,
    Object? winterBookingPrice = freezed,
    Object? winterEndDate = freezed,
    Object? winterStartDate = freezed,
    Object? currentSeason = freezed,
    Object? membershipId = freezed,
    Object? clubAssignmentsAsUser = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: freezed == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastName: freezed == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            postalCode: freezed == postalCode
                ? _value.postalCode
                : postalCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            houseNumber: freezed == houseNumber
                ? _value.houseNumber
                : houseNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            country: freezed == country
                ? _value.country
                : country // ignore: cast_nullable_to_non_nullable
                      as String?,
            city: freezed == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String?,
            street: freezed == street
                ? _value.street
                : street // ignore: cast_nullable_to_non_nullable
                      as String?,
            password: freezed == password
                ? _value.password
                : password // ignore: cast_nullable_to_non_nullable
                      as String?,
            phoneNumber: freezed == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            resetPasswordToken: freezed == resetPasswordToken
                ? _value.resetPasswordToken
                : resetPasswordToken // ignore: cast_nullable_to_non_nullable
                      as String?,
            resetPasswordExpires: freezed == resetPasswordExpires
                ? _value.resetPasswordExpires
                : resetPasswordExpires // ignore: cast_nullable_to_non_nullable
                      as String?,
            taxId: freezed == taxId
                ? _value.taxId
                : taxId // ignore: cast_nullable_to_non_nullable
                      as String?,
            trainingDay: freezed == trainingDay
                ? _value.trainingDay
                : trainingDay // ignore: cast_nullable_to_non_nullable
                      as String?,
            trainingTime: freezed == trainingTime
                ? _value.trainingTime
                : trainingTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            trainingColor: freezed == trainingColor
                ? _value.trainingColor
                : trainingColor // ignore: cast_nullable_to_non_nullable
                      as String?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as String?,
            useTax: freezed == useTax
                ? _value.useTax
                : useTax // ignore: cast_nullable_to_non_nullable
                      as bool?,
            invoiceLogoUrl: freezed == invoiceLogoUrl
                ? _value.invoiceLogoUrl
                : invoiceLogoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            profilePictureUrl: freezed == profilePictureUrl
                ? _value.profilePictureUrl
                : profilePictureUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            bankAccountNumber: freezed == bankAccountNumber
                ? _value.bankAccountNumber
                : bankAccountNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            bankCode: freezed == bankCode
                ? _value.bankCode
                : bankCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            iban: freezed == iban
                ? _value.iban
                : iban // ignore: cast_nullable_to_non_nullable
                      as String?,
            bic: freezed == bic
                ? _value.bic
                : bic // ignore: cast_nullable_to_non_nullable
                      as String?,
            paymentInfo: freezed == paymentInfo
                ? _value.paymentInfo
                : paymentInfo // ignore: cast_nullable_to_non_nullable
                      as String?,
            subscriptionType: freezed == subscriptionType
                ? _value.subscriptionType
                : subscriptionType // ignore: cast_nullable_to_non_nullable
                      as String?,
            subscriptionStatus: freezed == subscriptionStatus
                ? _value.subscriptionStatus
                : subscriptionStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            subscriptionExpiresAt: freezed == subscriptionExpiresAt
                ? _value.subscriptionExpiresAt
                : subscriptionExpiresAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            subscriptionStartedAt: freezed == subscriptionStartedAt
                ? _value.subscriptionStartedAt
                : subscriptionStartedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            paypalOrderId: freezed == paypalOrderId
                ? _value.paypalOrderId
                : paypalOrderId // ignore: cast_nullable_to_non_nullable
                      as String?,
            billingPeriod: freezed == billingPeriod
                ? _value.billingPeriod
                : billingPeriod // ignore: cast_nullable_to_non_nullable
                      as String?,
            associationName: freezed == associationName
                ? _value.associationName
                : associationName // ignore: cast_nullable_to_non_nullable
                      as String?,
            associationDescription: freezed == associationDescription
                ? _value.associationDescription
                : associationDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            pendingRegistration: freezed == pendingRegistration
                ? _value.pendingRegistration
                : pendingRegistration // ignore: cast_nullable_to_non_nullable
                      as bool?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            contactEmail: freezed == contactEmail
                ? _value.contactEmail
                : contactEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            aboutMe: freezed == aboutMe
                ? _value.aboutMe
                : aboutMe // ignore: cast_nullable_to_non_nullable
                      as String?,
            dtbId: freezed == dtbId
                ? _value.dtbId
                : dtbId // ignore: cast_nullable_to_non_nullable
                      as String?,
            performanceVal: freezed == performanceVal
                ? _value.performanceVal
                : performanceVal // ignore: cast_nullable_to_non_nullable
                      as String?,
            specialties: freezed == specialties
                ? _value.specialties
                : specialties // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            emailConfirmed: freezed == emailConfirmed
                ? _value.emailConfirmed
                : emailConfirmed // ignore: cast_nullable_to_non_nullable
                      as bool?,
            coachingLevel: freezed == coachingLevel
                ? _value.coachingLevel
                : coachingLevel // ignore: cast_nullable_to_non_nullable
                      as String?,
            summerMembershipPrice: freezed == summerMembershipPrice
                ? _value.summerMembershipPrice
                : summerMembershipPrice // ignore: cast_nullable_to_non_nullable
                      as int?,
            winterBookingPercentage: freezed == winterBookingPercentage
                ? _value.winterBookingPercentage
                : winterBookingPercentage // ignore: cast_nullable_to_non_nullable
                      as int?,
            winterBookingPrice: freezed == winterBookingPrice
                ? _value.winterBookingPrice
                : winterBookingPrice // ignore: cast_nullable_to_non_nullable
                      as int?,
            winterEndDate: freezed == winterEndDate
                ? _value.winterEndDate
                : winterEndDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            winterStartDate: freezed == winterStartDate
                ? _value.winterStartDate
                : winterStartDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            currentSeason: freezed == currentSeason
                ? _value.currentSeason
                : currentSeason // ignore: cast_nullable_to_non_nullable
                      as String?,
            membershipId: freezed == membershipId
                ? _value.membershipId
                : membershipId // ignore: cast_nullable_to_non_nullable
                      as String?,
            clubAssignmentsAsUser: null == clubAssignmentsAsUser
                ? _value.clubAssignmentsAsUser
                : clubAssignmentsAsUser // ignore: cast_nullable_to_non_nullable
                      as List<ClubAssignment>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserResponseImplCopyWith<$Res>
    implements $UserResponseCopyWith<$Res> {
  factory _$$UserResponseImplCopyWith(
    _$UserResponseImpl value,
    $Res Function(_$UserResponseImpl) then,
  ) = __$$UserResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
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
    String role,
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
    List<ClubAssignment> clubAssignmentsAsUser,
  });
}

/// @nodoc
class __$$UserResponseImplCopyWithImpl<$Res>
    extends _$UserResponseCopyWithImpl<$Res, _$UserResponseImpl>
    implements _$$UserResponseImplCopyWith<$Res> {
  __$$UserResponseImplCopyWithImpl(
    _$UserResponseImpl _value,
    $Res Function(_$UserResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = freezed,
    Object? postalCode = freezed,
    Object? houseNumber = freezed,
    Object? country = freezed,
    Object? city = freezed,
    Object? street = freezed,
    Object? password = freezed,
    Object? phoneNumber = freezed,
    Object? role = null,
    Object? resetPasswordToken = freezed,
    Object? resetPasswordExpires = freezed,
    Object? taxId = freezed,
    Object? trainingDay = freezed,
    Object? trainingTime = freezed,
    Object? trainingColor = freezed,
    Object? price = freezed,
    Object? useTax = freezed,
    Object? invoiceLogoUrl = freezed,
    Object? profilePictureUrl = freezed,
    Object? bankAccountNumber = freezed,
    Object? bankCode = freezed,
    Object? iban = freezed,
    Object? bic = freezed,
    Object? paymentInfo = freezed,
    Object? subscriptionType = freezed,
    Object? subscriptionStatus = freezed,
    Object? subscriptionExpiresAt = freezed,
    Object? subscriptionStartedAt = freezed,
    Object? paypalOrderId = freezed,
    Object? billingPeriod = freezed,
    Object? associationName = freezed,
    Object? associationDescription = freezed,
    Object? pendingRegistration = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? contactEmail = freezed,
    Object? aboutMe = freezed,
    Object? dtbId = freezed,
    Object? performanceVal = freezed,
    Object? specialties = freezed,
    Object? emailConfirmed = freezed,
    Object? coachingLevel = freezed,
    Object? summerMembershipPrice = freezed,
    Object? winterBookingPercentage = freezed,
    Object? winterBookingPrice = freezed,
    Object? winterEndDate = freezed,
    Object? winterStartDate = freezed,
    Object? currentSeason = freezed,
    Object? membershipId = freezed,
    Object? clubAssignmentsAsUser = null,
  }) {
    return _then(
      _$UserResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: freezed == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        postalCode: freezed == postalCode
            ? _value.postalCode
            : postalCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        houseNumber: freezed == houseNumber
            ? _value.houseNumber
            : houseNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        country: freezed == country
            ? _value.country
            : country // ignore: cast_nullable_to_non_nullable
                  as String?,
        city: freezed == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String?,
        street: freezed == street
            ? _value.street
            : street // ignore: cast_nullable_to_non_nullable
                  as String?,
        password: freezed == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String?,
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        resetPasswordToken: freezed == resetPasswordToken
            ? _value.resetPasswordToken
            : resetPasswordToken // ignore: cast_nullable_to_non_nullable
                  as String?,
        resetPasswordExpires: freezed == resetPasswordExpires
            ? _value.resetPasswordExpires
            : resetPasswordExpires // ignore: cast_nullable_to_non_nullable
                  as String?,
        taxId: freezed == taxId
            ? _value.taxId
            : taxId // ignore: cast_nullable_to_non_nullable
                  as String?,
        trainingDay: freezed == trainingDay
            ? _value.trainingDay
            : trainingDay // ignore: cast_nullable_to_non_nullable
                  as String?,
        trainingTime: freezed == trainingTime
            ? _value.trainingTime
            : trainingTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        trainingColor: freezed == trainingColor
            ? _value.trainingColor
            : trainingColor // ignore: cast_nullable_to_non_nullable
                  as String?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as String?,
        useTax: freezed == useTax
            ? _value.useTax
            : useTax // ignore: cast_nullable_to_non_nullable
                  as bool?,
        invoiceLogoUrl: freezed == invoiceLogoUrl
            ? _value.invoiceLogoUrl
            : invoiceLogoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        profilePictureUrl: freezed == profilePictureUrl
            ? _value.profilePictureUrl
            : profilePictureUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        bankAccountNumber: freezed == bankAccountNumber
            ? _value.bankAccountNumber
            : bankAccountNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        bankCode: freezed == bankCode
            ? _value.bankCode
            : bankCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        iban: freezed == iban
            ? _value.iban
            : iban // ignore: cast_nullable_to_non_nullable
                  as String?,
        bic: freezed == bic
            ? _value.bic
            : bic // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentInfo: freezed == paymentInfo
            ? _value.paymentInfo
            : paymentInfo // ignore: cast_nullable_to_non_nullable
                  as String?,
        subscriptionType: freezed == subscriptionType
            ? _value.subscriptionType
            : subscriptionType // ignore: cast_nullable_to_non_nullable
                  as String?,
        subscriptionStatus: freezed == subscriptionStatus
            ? _value.subscriptionStatus
            : subscriptionStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        subscriptionExpiresAt: freezed == subscriptionExpiresAt
            ? _value.subscriptionExpiresAt
            : subscriptionExpiresAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        subscriptionStartedAt: freezed == subscriptionStartedAt
            ? _value.subscriptionStartedAt
            : subscriptionStartedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        paypalOrderId: freezed == paypalOrderId
            ? _value.paypalOrderId
            : paypalOrderId // ignore: cast_nullable_to_non_nullable
                  as String?,
        billingPeriod: freezed == billingPeriod
            ? _value.billingPeriod
            : billingPeriod // ignore: cast_nullable_to_non_nullable
                  as String?,
        associationName: freezed == associationName
            ? _value.associationName
            : associationName // ignore: cast_nullable_to_non_nullable
                  as String?,
        associationDescription: freezed == associationDescription
            ? _value.associationDescription
            : associationDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        pendingRegistration: freezed == pendingRegistration
            ? _value.pendingRegistration
            : pendingRegistration // ignore: cast_nullable_to_non_nullable
                  as bool?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        contactEmail: freezed == contactEmail
            ? _value.contactEmail
            : contactEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        aboutMe: freezed == aboutMe
            ? _value.aboutMe
            : aboutMe // ignore: cast_nullable_to_non_nullable
                  as String?,
        dtbId: freezed == dtbId
            ? _value.dtbId
            : dtbId // ignore: cast_nullable_to_non_nullable
                  as String?,
        performanceVal: freezed == performanceVal
            ? _value.performanceVal
            : performanceVal // ignore: cast_nullable_to_non_nullable
                  as String?,
        specialties: freezed == specialties
            ? _value._specialties
            : specialties // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        emailConfirmed: freezed == emailConfirmed
            ? _value.emailConfirmed
            : emailConfirmed // ignore: cast_nullable_to_non_nullable
                  as bool?,
        coachingLevel: freezed == coachingLevel
            ? _value.coachingLevel
            : coachingLevel // ignore: cast_nullable_to_non_nullable
                  as String?,
        summerMembershipPrice: freezed == summerMembershipPrice
            ? _value.summerMembershipPrice
            : summerMembershipPrice // ignore: cast_nullable_to_non_nullable
                  as int?,
        winterBookingPercentage: freezed == winterBookingPercentage
            ? _value.winterBookingPercentage
            : winterBookingPercentage // ignore: cast_nullable_to_non_nullable
                  as int?,
        winterBookingPrice: freezed == winterBookingPrice
            ? _value.winterBookingPrice
            : winterBookingPrice // ignore: cast_nullable_to_non_nullable
                  as int?,
        winterEndDate: freezed == winterEndDate
            ? _value.winterEndDate
            : winterEndDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        winterStartDate: freezed == winterStartDate
            ? _value.winterStartDate
            : winterStartDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        currentSeason: freezed == currentSeason
            ? _value.currentSeason
            : currentSeason // ignore: cast_nullable_to_non_nullable
                  as String?,
        membershipId: freezed == membershipId
            ? _value.membershipId
            : membershipId // ignore: cast_nullable_to_non_nullable
                  as String?,
        clubAssignmentsAsUser: null == clubAssignmentsAsUser
            ? _value._clubAssignmentsAsUser
            : clubAssignmentsAsUser // ignore: cast_nullable_to_non_nullable
                  as List<ClubAssignment>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserResponseImpl implements _UserResponse {
  const _$UserResponseImpl({
    required this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.postalCode,
    this.houseNumber,
    this.country,
    this.city,
    this.street,
    this.password,
    this.phoneNumber,
    required this.role,
    this.resetPasswordToken,
    this.resetPasswordExpires,
    this.taxId,
    this.trainingDay,
    this.trainingTime,
    this.trainingColor,
    this.price,
    this.useTax,
    this.invoiceLogoUrl,
    this.profilePictureUrl,
    this.bankAccountNumber,
    this.bankCode,
    this.iban,
    this.bic,
    this.paymentInfo,
    this.subscriptionType,
    this.subscriptionStatus,
    this.subscriptionExpiresAt,
    this.subscriptionStartedAt,
    this.paypalOrderId,
    this.billingPeriod,
    this.associationName,
    this.associationDescription,
    this.pendingRegistration,
    this.createdAt,
    this.updatedAt,
    this.contactEmail,
    this.aboutMe,
    this.dtbId,
    this.performanceVal,
    final List<String>? specialties,
    this.emailConfirmed,
    this.coachingLevel,
    this.summerMembershipPrice,
    this.winterBookingPercentage,
    this.winterBookingPrice,
    this.winterEndDate,
    this.winterStartDate,
    this.currentSeason,
    this.membershipId,
    final List<ClubAssignment> clubAssignmentsAsUser = const [],
  }) : _specialties = specialties,
       _clubAssignmentsAsUser = clubAssignmentsAsUser;

  factory _$UserResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? email;
  @override
  final String? postalCode;
  @override
  final String? houseNumber;
  @override
  final String? country;
  @override
  final String? city;
  @override
  final String? street;
  @override
  final String? password;
  @override
  final String? phoneNumber;
  @override
  final String role;
  @override
  final String? resetPasswordToken;
  @override
  final String? resetPasswordExpires;
  @override
  final String? taxId;
  @override
  final String? trainingDay;
  @override
  final String? trainingTime;
  @override
  final String? trainingColor;
  @override
  final String? price;
  @override
  final bool? useTax;
  @override
  final String? invoiceLogoUrl;
  @override
  final String? profilePictureUrl;
  @override
  final String? bankAccountNumber;
  @override
  final String? bankCode;
  @override
  final String? iban;
  @override
  final String? bic;
  @override
  final String? paymentInfo;
  @override
  final String? subscriptionType;
  @override
  final String? subscriptionStatus;
  @override
  final String? subscriptionExpiresAt;
  @override
  final String? subscriptionStartedAt;
  @override
  final String? paypalOrderId;
  @override
  final String? billingPeriod;
  @override
  final String? associationName;
  @override
  final String? associationDescription;
  @override
  final bool? pendingRegistration;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  @override
  final String? contactEmail;
  @override
  final String? aboutMe;
  @override
  final String? dtbId;
  @override
  final String? performanceVal;
  final List<String>? _specialties;
  @override
  List<String>? get specialties {
    final value = _specialties;
    if (value == null) return null;
    if (_specialties is EqualUnmodifiableListView) return _specialties;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? emailConfirmed;
  @override
  final String? coachingLevel;
  @override
  final int? summerMembershipPrice;
  @override
  final int? winterBookingPercentage;
  @override
  final int? winterBookingPrice;
  @override
  final String? winterEndDate;
  @override
  final String? winterStartDate;
  @override
  final String? currentSeason;
  @override
  final String? membershipId;
  final List<ClubAssignment> _clubAssignmentsAsUser;
  @override
  @JsonKey()
  List<ClubAssignment> get clubAssignmentsAsUser {
    if (_clubAssignmentsAsUser is EqualUnmodifiableListView)
      return _clubAssignmentsAsUser;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_clubAssignmentsAsUser);
  }

  @override
  String toString() {
    return 'UserResponse(id: $id, firstName: $firstName, lastName: $lastName, email: $email, postalCode: $postalCode, houseNumber: $houseNumber, country: $country, city: $city, street: $street, password: $password, phoneNumber: $phoneNumber, role: $role, resetPasswordToken: $resetPasswordToken, resetPasswordExpires: $resetPasswordExpires, taxId: $taxId, trainingDay: $trainingDay, trainingTime: $trainingTime, trainingColor: $trainingColor, price: $price, useTax: $useTax, invoiceLogoUrl: $invoiceLogoUrl, profilePictureUrl: $profilePictureUrl, bankAccountNumber: $bankAccountNumber, bankCode: $bankCode, iban: $iban, bic: $bic, paymentInfo: $paymentInfo, subscriptionType: $subscriptionType, subscriptionStatus: $subscriptionStatus, subscriptionExpiresAt: $subscriptionExpiresAt, subscriptionStartedAt: $subscriptionStartedAt, paypalOrderId: $paypalOrderId, billingPeriod: $billingPeriod, associationName: $associationName, associationDescription: $associationDescription, pendingRegistration: $pendingRegistration, createdAt: $createdAt, updatedAt: $updatedAt, contactEmail: $contactEmail, aboutMe: $aboutMe, dtbId: $dtbId, performanceVal: $performanceVal, specialties: $specialties, emailConfirmed: $emailConfirmed, coachingLevel: $coachingLevel, summerMembershipPrice: $summerMembershipPrice, winterBookingPercentage: $winterBookingPercentage, winterBookingPrice: $winterBookingPrice, winterEndDate: $winterEndDate, winterStartDate: $winterStartDate, currentSeason: $currentSeason, membershipId: $membershipId, clubAssignmentsAsUser: $clubAssignmentsAsUser)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode) &&
            (identical(other.houseNumber, houseNumber) ||
                other.houseNumber == houseNumber) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.street, street) || other.street == street) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.resetPasswordToken, resetPasswordToken) ||
                other.resetPasswordToken == resetPasswordToken) &&
            (identical(other.resetPasswordExpires, resetPasswordExpires) ||
                other.resetPasswordExpires == resetPasswordExpires) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
            (identical(other.trainingDay, trainingDay) ||
                other.trainingDay == trainingDay) &&
            (identical(other.trainingTime, trainingTime) ||
                other.trainingTime == trainingTime) &&
            (identical(other.trainingColor, trainingColor) ||
                other.trainingColor == trainingColor) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.useTax, useTax) || other.useTax == useTax) &&
            (identical(other.invoiceLogoUrl, invoiceLogoUrl) ||
                other.invoiceLogoUrl == invoiceLogoUrl) &&
            (identical(other.profilePictureUrl, profilePictureUrl) ||
                other.profilePictureUrl == profilePictureUrl) &&
            (identical(other.bankAccountNumber, bankAccountNumber) ||
                other.bankAccountNumber == bankAccountNumber) &&
            (identical(other.bankCode, bankCode) ||
                other.bankCode == bankCode) &&
            (identical(other.iban, iban) || other.iban == iban) &&
            (identical(other.bic, bic) || other.bic == bic) &&
            (identical(other.paymentInfo, paymentInfo) ||
                other.paymentInfo == paymentInfo) &&
            (identical(other.subscriptionType, subscriptionType) ||
                other.subscriptionType == subscriptionType) &&
            (identical(other.subscriptionStatus, subscriptionStatus) ||
                other.subscriptionStatus == subscriptionStatus) &&
            (identical(other.subscriptionExpiresAt, subscriptionExpiresAt) ||
                other.subscriptionExpiresAt == subscriptionExpiresAt) &&
            (identical(other.subscriptionStartedAt, subscriptionStartedAt) ||
                other.subscriptionStartedAt == subscriptionStartedAt) &&
            (identical(other.paypalOrderId, paypalOrderId) ||
                other.paypalOrderId == paypalOrderId) &&
            (identical(other.billingPeriod, billingPeriod) ||
                other.billingPeriod == billingPeriod) &&
            (identical(other.associationName, associationName) ||
                other.associationName == associationName) &&
            (identical(other.associationDescription, associationDescription) ||
                other.associationDescription == associationDescription) &&
            (identical(other.pendingRegistration, pendingRegistration) ||
                other.pendingRegistration == pendingRegistration) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.contactEmail, contactEmail) ||
                other.contactEmail == contactEmail) &&
            (identical(other.aboutMe, aboutMe) || other.aboutMe == aboutMe) &&
            (identical(other.dtbId, dtbId) || other.dtbId == dtbId) &&
            (identical(other.performanceVal, performanceVal) ||
                other.performanceVal == performanceVal) &&
            const DeepCollectionEquality().equals(
              other._specialties,
              _specialties,
            ) &&
            (identical(other.emailConfirmed, emailConfirmed) ||
                other.emailConfirmed == emailConfirmed) &&
            (identical(other.coachingLevel, coachingLevel) ||
                other.coachingLevel == coachingLevel) &&
            (identical(other.summerMembershipPrice, summerMembershipPrice) ||
                other.summerMembershipPrice == summerMembershipPrice) &&
            (identical(
                  other.winterBookingPercentage,
                  winterBookingPercentage,
                ) ||
                other.winterBookingPercentage == winterBookingPercentage) &&
            (identical(other.winterBookingPrice, winterBookingPrice) ||
                other.winterBookingPrice == winterBookingPrice) &&
            (identical(other.winterEndDate, winterEndDate) ||
                other.winterEndDate == winterEndDate) &&
            (identical(other.winterStartDate, winterStartDate) ||
                other.winterStartDate == winterStartDate) &&
            (identical(other.currentSeason, currentSeason) ||
                other.currentSeason == currentSeason) &&
            (identical(other.membershipId, membershipId) ||
                other.membershipId == membershipId) &&
            const DeepCollectionEquality().equals(
              other._clubAssignmentsAsUser,
              _clubAssignmentsAsUser,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    firstName,
    lastName,
    email,
    postalCode,
    houseNumber,
    country,
    city,
    street,
    password,
    phoneNumber,
    role,
    resetPasswordToken,
    resetPasswordExpires,
    taxId,
    trainingDay,
    trainingTime,
    trainingColor,
    price,
    useTax,
    invoiceLogoUrl,
    profilePictureUrl,
    bankAccountNumber,
    bankCode,
    iban,
    bic,
    paymentInfo,
    subscriptionType,
    subscriptionStatus,
    subscriptionExpiresAt,
    subscriptionStartedAt,
    paypalOrderId,
    billingPeriod,
    associationName,
    associationDescription,
    pendingRegistration,
    createdAt,
    updatedAt,
    contactEmail,
    aboutMe,
    dtbId,
    performanceVal,
    const DeepCollectionEquality().hash(_specialties),
    emailConfirmed,
    coachingLevel,
    summerMembershipPrice,
    winterBookingPercentage,
    winterBookingPrice,
    winterEndDate,
    winterStartDate,
    currentSeason,
    membershipId,
    const DeepCollectionEquality().hash(_clubAssignmentsAsUser),
  ]);

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserResponseImplCopyWith<_$UserResponseImpl> get copyWith =>
      __$$UserResponseImplCopyWithImpl<_$UserResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserResponseImplToJson(this);
  }
}

abstract class _UserResponse implements UserResponse {
  const factory _UserResponse({
    required final String id,
    final String? firstName,
    final String? lastName,
    final String? email,
    final String? postalCode,
    final String? houseNumber,
    final String? country,
    final String? city,
    final String? street,
    final String? password,
    final String? phoneNumber,
    required final String role,
    final String? resetPasswordToken,
    final String? resetPasswordExpires,
    final String? taxId,
    final String? trainingDay,
    final String? trainingTime,
    final String? trainingColor,
    final String? price,
    final bool? useTax,
    final String? invoiceLogoUrl,
    final String? profilePictureUrl,
    final String? bankAccountNumber,
    final String? bankCode,
    final String? iban,
    final String? bic,
    final String? paymentInfo,
    final String? subscriptionType,
    final String? subscriptionStatus,
    final String? subscriptionExpiresAt,
    final String? subscriptionStartedAt,
    final String? paypalOrderId,
    final String? billingPeriod,
    final String? associationName,
    final String? associationDescription,
    final bool? pendingRegistration,
    final String? createdAt,
    final String? updatedAt,
    final String? contactEmail,
    final String? aboutMe,
    final String? dtbId,
    final String? performanceVal,
    final List<String>? specialties,
    final bool? emailConfirmed,
    final String? coachingLevel,
    final int? summerMembershipPrice,
    final int? winterBookingPercentage,
    final int? winterBookingPrice,
    final String? winterEndDate,
    final String? winterStartDate,
    final String? currentSeason,
    final String? membershipId,
    final List<ClubAssignment> clubAssignmentsAsUser,
  }) = _$UserResponseImpl;

  factory _UserResponse.fromJson(Map<String, dynamic> json) =
      _$UserResponseImpl.fromJson;

  @override
  String get id;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get email;
  @override
  String? get postalCode;
  @override
  String? get houseNumber;
  @override
  String? get country;
  @override
  String? get city;
  @override
  String? get street;
  @override
  String? get password;
  @override
  String? get phoneNumber;
  @override
  String get role;
  @override
  String? get resetPasswordToken;
  @override
  String? get resetPasswordExpires;
  @override
  String? get taxId;
  @override
  String? get trainingDay;
  @override
  String? get trainingTime;
  @override
  String? get trainingColor;
  @override
  String? get price;
  @override
  bool? get useTax;
  @override
  String? get invoiceLogoUrl;
  @override
  String? get profilePictureUrl;
  @override
  String? get bankAccountNumber;
  @override
  String? get bankCode;
  @override
  String? get iban;
  @override
  String? get bic;
  @override
  String? get paymentInfo;
  @override
  String? get subscriptionType;
  @override
  String? get subscriptionStatus;
  @override
  String? get subscriptionExpiresAt;
  @override
  String? get subscriptionStartedAt;
  @override
  String? get paypalOrderId;
  @override
  String? get billingPeriod;
  @override
  String? get associationName;
  @override
  String? get associationDescription;
  @override
  bool? get pendingRegistration;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  String? get contactEmail;
  @override
  String? get aboutMe;
  @override
  String? get dtbId;
  @override
  String? get performanceVal;
  @override
  List<String>? get specialties;
  @override
  bool? get emailConfirmed;
  @override
  String? get coachingLevel;
  @override
  int? get summerMembershipPrice;
  @override
  int? get winterBookingPercentage;
  @override
  int? get winterBookingPrice;
  @override
  String? get winterEndDate;
  @override
  String? get winterStartDate;
  @override
  String? get currentSeason;
  @override
  String? get membershipId;
  @override
  List<ClubAssignment> get clubAssignmentsAsUser;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserResponseImplCopyWith<_$UserResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ClubAssignment _$ClubAssignmentFromJson(Map<String, dynamic> json) {
  return _ClubAssignment.fromJson(json);
}

/// @nodoc
mixin _$ClubAssignment {
  Club get club => throw _privateConstructorUsedError;

  /// Serializes this ClubAssignment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClubAssignment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClubAssignmentCopyWith<ClubAssignment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClubAssignmentCopyWith<$Res> {
  factory $ClubAssignmentCopyWith(
    ClubAssignment value,
    $Res Function(ClubAssignment) then,
  ) = _$ClubAssignmentCopyWithImpl<$Res, ClubAssignment>;
  @useResult
  $Res call({Club club});

  $ClubCopyWith<$Res> get club;
}

/// @nodoc
class _$ClubAssignmentCopyWithImpl<$Res, $Val extends ClubAssignment>
    implements $ClubAssignmentCopyWith<$Res> {
  _$ClubAssignmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClubAssignment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? club = null}) {
    return _then(
      _value.copyWith(
            club: null == club
                ? _value.club
                : club // ignore: cast_nullable_to_non_nullable
                      as Club,
          )
          as $Val,
    );
  }

  /// Create a copy of ClubAssignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClubCopyWith<$Res> get club {
    return $ClubCopyWith<$Res>(_value.club, (value) {
      return _then(_value.copyWith(club: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ClubAssignmentImplCopyWith<$Res>
    implements $ClubAssignmentCopyWith<$Res> {
  factory _$$ClubAssignmentImplCopyWith(
    _$ClubAssignmentImpl value,
    $Res Function(_$ClubAssignmentImpl) then,
  ) = __$$ClubAssignmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Club club});

  @override
  $ClubCopyWith<$Res> get club;
}

/// @nodoc
class __$$ClubAssignmentImplCopyWithImpl<$Res>
    extends _$ClubAssignmentCopyWithImpl<$Res, _$ClubAssignmentImpl>
    implements _$$ClubAssignmentImplCopyWith<$Res> {
  __$$ClubAssignmentImplCopyWithImpl(
    _$ClubAssignmentImpl _value,
    $Res Function(_$ClubAssignmentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClubAssignment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? club = null}) {
    return _then(
      _$ClubAssignmentImpl(
        club: null == club
            ? _value.club
            : club // ignore: cast_nullable_to_non_nullable
                  as Club,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClubAssignmentImpl implements _ClubAssignment {
  const _$ClubAssignmentImpl({required this.club});

  factory _$ClubAssignmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClubAssignmentImplFromJson(json);

  @override
  final Club club;

  @override
  String toString() {
    return 'ClubAssignment(club: $club)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClubAssignmentImpl &&
            (identical(other.club, club) || other.club == club));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, club);

  /// Create a copy of ClubAssignment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClubAssignmentImplCopyWith<_$ClubAssignmentImpl> get copyWith =>
      __$$ClubAssignmentImplCopyWithImpl<_$ClubAssignmentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ClubAssignmentImplToJson(this);
  }
}

abstract class _ClubAssignment implements ClubAssignment {
  const factory _ClubAssignment({required final Club club}) =
      _$ClubAssignmentImpl;

  factory _ClubAssignment.fromJson(Map<String, dynamic> json) =
      _$ClubAssignmentImpl.fromJson;

  @override
  Club get club;

  /// Create a copy of ClubAssignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClubAssignmentImplCopyWith<_$ClubAssignmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Club _$ClubFromJson(Map<String, dynamic> json) {
  return _Club.fromJson(json);
}

/// @nodoc
mixin _$Club {
  String get id => throw _privateConstructorUsedError;
  String? get associationName => throw _privateConstructorUsedError;

  /// Serializes this Club to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Club
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClubCopyWith<Club> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClubCopyWith<$Res> {
  factory $ClubCopyWith(Club value, $Res Function(Club) then) =
      _$ClubCopyWithImpl<$Res, Club>;
  @useResult
  $Res call({String id, String? associationName});
}

/// @nodoc
class _$ClubCopyWithImpl<$Res, $Val extends Club>
    implements $ClubCopyWith<$Res> {
  _$ClubCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Club
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? associationName = freezed}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            associationName: freezed == associationName
                ? _value.associationName
                : associationName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClubImplCopyWith<$Res> implements $ClubCopyWith<$Res> {
  factory _$$ClubImplCopyWith(
    _$ClubImpl value,
    $Res Function(_$ClubImpl) then,
  ) = __$$ClubImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String? associationName});
}

/// @nodoc
class __$$ClubImplCopyWithImpl<$Res>
    extends _$ClubCopyWithImpl<$Res, _$ClubImpl>
    implements _$$ClubImplCopyWith<$Res> {
  __$$ClubImplCopyWithImpl(_$ClubImpl _value, $Res Function(_$ClubImpl) _then)
    : super(_value, _then);

  /// Create a copy of Club
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? associationName = freezed}) {
    return _then(
      _$ClubImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        associationName: freezed == associationName
            ? _value.associationName
            : associationName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClubImpl implements _Club {
  const _$ClubImpl({required this.id, this.associationName});

  factory _$ClubImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClubImplFromJson(json);

  @override
  final String id;
  @override
  final String? associationName;

  @override
  String toString() {
    return 'Club(id: $id, associationName: $associationName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClubImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.associationName, associationName) ||
                other.associationName == associationName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, associationName);

  /// Create a copy of Club
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClubImplCopyWith<_$ClubImpl> get copyWith =>
      __$$ClubImplCopyWithImpl<_$ClubImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClubImplToJson(this);
  }
}

abstract class _Club implements Club {
  const factory _Club({
    required final String id,
    final String? associationName,
  }) = _$ClubImpl;

  factory _Club.fromJson(Map<String, dynamic> json) = _$ClubImpl.fromJson;

  @override
  String get id;
  @override
  String? get associationName;

  /// Create a copy of Club
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClubImplCopyWith<_$ClubImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
