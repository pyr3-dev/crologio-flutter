// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

InvoiceResponse _$InvoiceResponseFromJson(Map<String, dynamic> json) {
  return _InvoiceResponse.fromJson(json);
}

/// @nodoc
mixin _$InvoiceResponse {
  String get id => throw _privateConstructorUsedError;
  String get coachId => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  bool get useTax => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // paid, unpaid, email_sent
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  DateTime? get emailSentDate => throw _privateConstructorUsedError;
  DateTime? get invoicePaidDate => throw _privateConstructorUsedError;
  String get scheduleId => throw _privateConstructorUsedError;
  StudentInfo get student => throw _privateConstructorUsedError;
  CoachInfo get coach => throw _privateConstructorUsedError;
  ScheduleInfo get schedule => throw _privateConstructorUsedError;

  /// Serializes this InvoiceResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceResponseCopyWith<InvoiceResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceResponseCopyWith<$Res> {
  factory $InvoiceResponseCopyWith(
    InvoiceResponse value,
    $Res Function(InvoiceResponse) then,
  ) = _$InvoiceResponseCopyWithImpl<$Res, InvoiceResponse>;
  @useResult
  $Res call({
    String id,
    String coachId,
    String studentId,
    String amount,
    String currency,
    bool useTax,
    String status,
    DateTime createdAt,
    DateTime updatedAt,
    DateTime date,
    DateTime? emailSentDate,
    DateTime? invoicePaidDate,
    String scheduleId,
    StudentInfo student,
    CoachInfo coach,
    ScheduleInfo schedule,
  });

  $StudentInfoCopyWith<$Res> get student;
  $CoachInfoCopyWith<$Res> get coach;
  $ScheduleInfoCopyWith<$Res> get schedule;
}

/// @nodoc
class _$InvoiceResponseCopyWithImpl<$Res, $Val extends InvoiceResponse>
    implements $InvoiceResponseCopyWith<$Res> {
  _$InvoiceResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? coachId = null,
    Object? studentId = null,
    Object? amount = null,
    Object? currency = null,
    Object? useTax = null,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? date = null,
    Object? emailSentDate = freezed,
    Object? invoicePaidDate = freezed,
    Object? scheduleId = null,
    Object? student = null,
    Object? coach = null,
    Object? schedule = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            coachId: null == coachId
                ? _value.coachId
                : coachId // ignore: cast_nullable_to_non_nullable
                      as String,
            studentId: null == studentId
                ? _value.studentId
                : studentId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            useTax: null == useTax
                ? _value.useTax
                : useTax // ignore: cast_nullable_to_non_nullable
                      as bool,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            emailSentDate: freezed == emailSentDate
                ? _value.emailSentDate
                : emailSentDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            invoicePaidDate: freezed == invoicePaidDate
                ? _value.invoicePaidDate
                : invoicePaidDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            scheduleId: null == scheduleId
                ? _value.scheduleId
                : scheduleId // ignore: cast_nullable_to_non_nullable
                      as String,
            student: null == student
                ? _value.student
                : student // ignore: cast_nullable_to_non_nullable
                      as StudentInfo,
            coach: null == coach
                ? _value.coach
                : coach // ignore: cast_nullable_to_non_nullable
                      as CoachInfo,
            schedule: null == schedule
                ? _value.schedule
                : schedule // ignore: cast_nullable_to_non_nullable
                      as ScheduleInfo,
          )
          as $Val,
    );
  }

  /// Create a copy of InvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StudentInfoCopyWith<$Res> get student {
    return $StudentInfoCopyWith<$Res>(_value.student, (value) {
      return _then(_value.copyWith(student: value) as $Val);
    });
  }

  /// Create a copy of InvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoachInfoCopyWith<$Res> get coach {
    return $CoachInfoCopyWith<$Res>(_value.coach, (value) {
      return _then(_value.copyWith(coach: value) as $Val);
    });
  }

  /// Create a copy of InvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ScheduleInfoCopyWith<$Res> get schedule {
    return $ScheduleInfoCopyWith<$Res>(_value.schedule, (value) {
      return _then(_value.copyWith(schedule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InvoiceResponseImplCopyWith<$Res>
    implements $InvoiceResponseCopyWith<$Res> {
  factory _$$InvoiceResponseImplCopyWith(
    _$InvoiceResponseImpl value,
    $Res Function(_$InvoiceResponseImpl) then,
  ) = __$$InvoiceResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String coachId,
    String studentId,
    String amount,
    String currency,
    bool useTax,
    String status,
    DateTime createdAt,
    DateTime updatedAt,
    DateTime date,
    DateTime? emailSentDate,
    DateTime? invoicePaidDate,
    String scheduleId,
    StudentInfo student,
    CoachInfo coach,
    ScheduleInfo schedule,
  });

  @override
  $StudentInfoCopyWith<$Res> get student;
  @override
  $CoachInfoCopyWith<$Res> get coach;
  @override
  $ScheduleInfoCopyWith<$Res> get schedule;
}

/// @nodoc
class __$$InvoiceResponseImplCopyWithImpl<$Res>
    extends _$InvoiceResponseCopyWithImpl<$Res, _$InvoiceResponseImpl>
    implements _$$InvoiceResponseImplCopyWith<$Res> {
  __$$InvoiceResponseImplCopyWithImpl(
    _$InvoiceResponseImpl _value,
    $Res Function(_$InvoiceResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? coachId = null,
    Object? studentId = null,
    Object? amount = null,
    Object? currency = null,
    Object? useTax = null,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? date = null,
    Object? emailSentDate = freezed,
    Object? invoicePaidDate = freezed,
    Object? scheduleId = null,
    Object? student = null,
    Object? coach = null,
    Object? schedule = null,
  }) {
    return _then(
      _$InvoiceResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        coachId: null == coachId
            ? _value.coachId
            : coachId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _value.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        useTax: null == useTax
            ? _value.useTax
            : useTax // ignore: cast_nullable_to_non_nullable
                  as bool,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        emailSentDate: freezed == emailSentDate
            ? _value.emailSentDate
            : emailSentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        invoicePaidDate: freezed == invoicePaidDate
            ? _value.invoicePaidDate
            : invoicePaidDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        scheduleId: null == scheduleId
            ? _value.scheduleId
            : scheduleId // ignore: cast_nullable_to_non_nullable
                  as String,
        student: null == student
            ? _value.student
            : student // ignore: cast_nullable_to_non_nullable
                  as StudentInfo,
        coach: null == coach
            ? _value.coach
            : coach // ignore: cast_nullable_to_non_nullable
                  as CoachInfo,
        schedule: null == schedule
            ? _value.schedule
            : schedule // ignore: cast_nullable_to_non_nullable
                  as ScheduleInfo,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceResponseImpl implements _InvoiceResponse {
  const _$InvoiceResponseImpl({
    required this.id,
    required this.coachId,
    required this.studentId,
    required this.amount,
    required this.currency,
    required this.useTax,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.date,
    this.emailSentDate,
    this.invoicePaidDate,
    required this.scheduleId,
    required this.student,
    required this.coach,
    required this.schedule,
  });

  factory _$InvoiceResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String coachId;
  @override
  final String studentId;
  @override
  final String amount;
  @override
  final String currency;
  @override
  final bool useTax;
  @override
  final String status;
  // paid, unpaid, email_sent
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final DateTime date;
  @override
  final DateTime? emailSentDate;
  @override
  final DateTime? invoicePaidDate;
  @override
  final String scheduleId;
  @override
  final StudentInfo student;
  @override
  final CoachInfo coach;
  @override
  final ScheduleInfo schedule;

  @override
  String toString() {
    return 'InvoiceResponse(id: $id, coachId: $coachId, studentId: $studentId, amount: $amount, currency: $currency, useTax: $useTax, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, date: $date, emailSentDate: $emailSentDate, invoicePaidDate: $invoicePaidDate, scheduleId: $scheduleId, student: $student, coach: $coach, schedule: $schedule)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.coachId, coachId) || other.coachId == coachId) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.useTax, useTax) || other.useTax == useTax) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.emailSentDate, emailSentDate) ||
                other.emailSentDate == emailSentDate) &&
            (identical(other.invoicePaidDate, invoicePaidDate) ||
                other.invoicePaidDate == invoicePaidDate) &&
            (identical(other.scheduleId, scheduleId) ||
                other.scheduleId == scheduleId) &&
            (identical(other.student, student) || other.student == student) &&
            (identical(other.coach, coach) || other.coach == coach) &&
            (identical(other.schedule, schedule) ||
                other.schedule == schedule));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    coachId,
    studentId,
    amount,
    currency,
    useTax,
    status,
    createdAt,
    updatedAt,
    date,
    emailSentDate,
    invoicePaidDate,
    scheduleId,
    student,
    coach,
    schedule,
  );

  /// Create a copy of InvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceResponseImplCopyWith<_$InvoiceResponseImpl> get copyWith =>
      __$$InvoiceResponseImplCopyWithImpl<_$InvoiceResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceResponseImplToJson(this);
  }
}

abstract class _InvoiceResponse implements InvoiceResponse {
  const factory _InvoiceResponse({
    required final String id,
    required final String coachId,
    required final String studentId,
    required final String amount,
    required final String currency,
    required final bool useTax,
    required final String status,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    required final DateTime date,
    final DateTime? emailSentDate,
    final DateTime? invoicePaidDate,
    required final String scheduleId,
    required final StudentInfo student,
    required final CoachInfo coach,
    required final ScheduleInfo schedule,
  }) = _$InvoiceResponseImpl;

  factory _InvoiceResponse.fromJson(Map<String, dynamic> json) =
      _$InvoiceResponseImpl.fromJson;

  @override
  String get id;
  @override
  String get coachId;
  @override
  String get studentId;
  @override
  String get amount;
  @override
  String get currency;
  @override
  bool get useTax;
  @override
  String get status; // paid, unpaid, email_sent
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  DateTime get date;
  @override
  DateTime? get emailSentDate;
  @override
  DateTime? get invoicePaidDate;
  @override
  String get scheduleId;
  @override
  StudentInfo get student;
  @override
  CoachInfo get coach;
  @override
  ScheduleInfo get schedule;

  /// Create a copy of InvoiceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceResponseImplCopyWith<_$InvoiceResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StudentInfo _$StudentInfoFromJson(Map<String, dynamic> json) {
  return _StudentInfo.fromJson(json);
}

/// @nodoc
mixin _$StudentInfo {
  String get id => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get postalCode => throw _privateConstructorUsedError;
  String? get houseNumber => throw _privateConstructorUsedError;
  String? get country => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get street => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get taxId => throw _privateConstructorUsedError;
  String? get invoiceLogoUrl => throw _privateConstructorUsedError;
  String? get profilePictureUrl => throw _privateConstructorUsedError;
  String? get bankAccountNumber => throw _privateConstructorUsedError;
  String? get bankCode => throw _privateConstructorUsedError;
  String? get iban => throw _privateConstructorUsedError;
  String? get bic => throw _privateConstructorUsedError;
  String? get paymentInfo => throw _privateConstructorUsedError;

  /// Serializes this StudentInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudentInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentInfoCopyWith<StudentInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentInfoCopyWith<$Res> {
  factory $StudentInfoCopyWith(
    StudentInfo value,
    $Res Function(StudentInfo) then,
  ) = _$StudentInfoCopyWithImpl<$Res, StudentInfo>;
  @useResult
  $Res call({
    String id,
    String firstName,
    String lastName,
    String email,
    String? postalCode,
    String? houseNumber,
    String? country,
    String? city,
    String? street,
    String? phoneNumber,
    String? taxId,
    String? invoiceLogoUrl,
    String? profilePictureUrl,
    String? bankAccountNumber,
    String? bankCode,
    String? iban,
    String? bic,
    String? paymentInfo,
  });
}

/// @nodoc
class _$StudentInfoCopyWithImpl<$Res, $Val extends StudentInfo>
    implements $StudentInfoCopyWith<$Res> {
  _$StudentInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = null,
    Object? postalCode = freezed,
    Object? houseNumber = freezed,
    Object? country = freezed,
    Object? city = freezed,
    Object? street = freezed,
    Object? phoneNumber = freezed,
    Object? taxId = freezed,
    Object? invoiceLogoUrl = freezed,
    Object? profilePictureUrl = freezed,
    Object? bankAccountNumber = freezed,
    Object? bankCode = freezed,
    Object? iban = freezed,
    Object? bic = freezed,
    Object? paymentInfo = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: null == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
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
            phoneNumber: freezed == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            taxId: freezed == taxId
                ? _value.taxId
                : taxId // ignore: cast_nullable_to_non_nullable
                      as String?,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StudentInfoImplCopyWith<$Res>
    implements $StudentInfoCopyWith<$Res> {
  factory _$$StudentInfoImplCopyWith(
    _$StudentInfoImpl value,
    $Res Function(_$StudentInfoImpl) then,
  ) = __$$StudentInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String firstName,
    String lastName,
    String email,
    String? postalCode,
    String? houseNumber,
    String? country,
    String? city,
    String? street,
    String? phoneNumber,
    String? taxId,
    String? invoiceLogoUrl,
    String? profilePictureUrl,
    String? bankAccountNumber,
    String? bankCode,
    String? iban,
    String? bic,
    String? paymentInfo,
  });
}

/// @nodoc
class __$$StudentInfoImplCopyWithImpl<$Res>
    extends _$StudentInfoCopyWithImpl<$Res, _$StudentInfoImpl>
    implements _$$StudentInfoImplCopyWith<$Res> {
  __$$StudentInfoImplCopyWithImpl(
    _$StudentInfoImpl _value,
    $Res Function(_$StudentInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = null,
    Object? postalCode = freezed,
    Object? houseNumber = freezed,
    Object? country = freezed,
    Object? city = freezed,
    Object? street = freezed,
    Object? phoneNumber = freezed,
    Object? taxId = freezed,
    Object? invoiceLogoUrl = freezed,
    Object? profilePictureUrl = freezed,
    Object? bankAccountNumber = freezed,
    Object? bankCode = freezed,
    Object? iban = freezed,
    Object? bic = freezed,
    Object? paymentInfo = freezed,
  }) {
    return _then(
      _$StudentInfoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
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
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        taxId: freezed == taxId
            ? _value.taxId
            : taxId // ignore: cast_nullable_to_non_nullable
                  as String?,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentInfoImpl implements _StudentInfo {
  const _$StudentInfoImpl({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.postalCode,
    this.houseNumber,
    this.country,
    this.city,
    this.street,
    this.phoneNumber,
    this.taxId,
    this.invoiceLogoUrl,
    this.profilePictureUrl,
    this.bankAccountNumber,
    this.bankCode,
    this.iban,
    this.bic,
    this.paymentInfo,
  });

  factory _$StudentInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentInfoImplFromJson(json);

  @override
  final String id;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String email;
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
  final String? phoneNumber;
  @override
  final String? taxId;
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
  String toString() {
    return 'StudentInfo(id: $id, firstName: $firstName, lastName: $lastName, email: $email, postalCode: $postalCode, houseNumber: $houseNumber, country: $country, city: $city, street: $street, phoneNumber: $phoneNumber, taxId: $taxId, invoiceLogoUrl: $invoiceLogoUrl, profilePictureUrl: $profilePictureUrl, bankAccountNumber: $bankAccountNumber, bankCode: $bankCode, iban: $iban, bic: $bic, paymentInfo: $paymentInfo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentInfoImpl &&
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
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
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
                other.paymentInfo == paymentInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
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
    phoneNumber,
    taxId,
    invoiceLogoUrl,
    profilePictureUrl,
    bankAccountNumber,
    bankCode,
    iban,
    bic,
    paymentInfo,
  );

  /// Create a copy of StudentInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentInfoImplCopyWith<_$StudentInfoImpl> get copyWith =>
      __$$StudentInfoImplCopyWithImpl<_$StudentInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentInfoImplToJson(this);
  }
}

abstract class _StudentInfo implements StudentInfo {
  const factory _StudentInfo({
    required final String id,
    required final String firstName,
    required final String lastName,
    required final String email,
    final String? postalCode,
    final String? houseNumber,
    final String? country,
    final String? city,
    final String? street,
    final String? phoneNumber,
    final String? taxId,
    final String? invoiceLogoUrl,
    final String? profilePictureUrl,
    final String? bankAccountNumber,
    final String? bankCode,
    final String? iban,
    final String? bic,
    final String? paymentInfo,
  }) = _$StudentInfoImpl;

  factory _StudentInfo.fromJson(Map<String, dynamic> json) =
      _$StudentInfoImpl.fromJson;

  @override
  String get id;
  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String get email;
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
  String? get phoneNumber;
  @override
  String? get taxId;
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

  /// Create a copy of StudentInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentInfoImplCopyWith<_$StudentInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoachInfo _$CoachInfoFromJson(Map<String, dynamic> json) {
  return _CoachInfo.fromJson(json);
}

/// @nodoc
mixin _$CoachInfo {
  String get id => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get postalCode => throw _privateConstructorUsedError;
  String? get houseNumber => throw _privateConstructorUsedError;
  String? get country => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get street => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get taxId => throw _privateConstructorUsedError;
  String? get invoiceLogoUrl => throw _privateConstructorUsedError;
  String? get profilePictureUrl => throw _privateConstructorUsedError;
  String? get bankAccountNumber => throw _privateConstructorUsedError;
  String? get bankCode => throw _privateConstructorUsedError;
  String? get iban => throw _privateConstructorUsedError;
  String? get bic => throw _privateConstructorUsedError;
  String? get paymentInfo => throw _privateConstructorUsedError;

  /// Serializes this CoachInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoachInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoachInfoCopyWith<CoachInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoachInfoCopyWith<$Res> {
  factory $CoachInfoCopyWith(CoachInfo value, $Res Function(CoachInfo) then) =
      _$CoachInfoCopyWithImpl<$Res, CoachInfo>;
  @useResult
  $Res call({
    String id,
    String firstName,
    String lastName,
    String email,
    String? postalCode,
    String? houseNumber,
    String? country,
    String? city,
    String? street,
    String? phoneNumber,
    String? taxId,
    String? invoiceLogoUrl,
    String? profilePictureUrl,
    String? bankAccountNumber,
    String? bankCode,
    String? iban,
    String? bic,
    String? paymentInfo,
  });
}

/// @nodoc
class _$CoachInfoCopyWithImpl<$Res, $Val extends CoachInfo>
    implements $CoachInfoCopyWith<$Res> {
  _$CoachInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoachInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = null,
    Object? postalCode = freezed,
    Object? houseNumber = freezed,
    Object? country = freezed,
    Object? city = freezed,
    Object? street = freezed,
    Object? phoneNumber = freezed,
    Object? taxId = freezed,
    Object? invoiceLogoUrl = freezed,
    Object? profilePictureUrl = freezed,
    Object? bankAccountNumber = freezed,
    Object? bankCode = freezed,
    Object? iban = freezed,
    Object? bic = freezed,
    Object? paymentInfo = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: null == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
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
            phoneNumber: freezed == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            taxId: freezed == taxId
                ? _value.taxId
                : taxId // ignore: cast_nullable_to_non_nullable
                      as String?,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CoachInfoImplCopyWith<$Res>
    implements $CoachInfoCopyWith<$Res> {
  factory _$$CoachInfoImplCopyWith(
    _$CoachInfoImpl value,
    $Res Function(_$CoachInfoImpl) then,
  ) = __$$CoachInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String firstName,
    String lastName,
    String email,
    String? postalCode,
    String? houseNumber,
    String? country,
    String? city,
    String? street,
    String? phoneNumber,
    String? taxId,
    String? invoiceLogoUrl,
    String? profilePictureUrl,
    String? bankAccountNumber,
    String? bankCode,
    String? iban,
    String? bic,
    String? paymentInfo,
  });
}

/// @nodoc
class __$$CoachInfoImplCopyWithImpl<$Res>
    extends _$CoachInfoCopyWithImpl<$Res, _$CoachInfoImpl>
    implements _$$CoachInfoImplCopyWith<$Res> {
  __$$CoachInfoImplCopyWithImpl(
    _$CoachInfoImpl _value,
    $Res Function(_$CoachInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CoachInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = null,
    Object? postalCode = freezed,
    Object? houseNumber = freezed,
    Object? country = freezed,
    Object? city = freezed,
    Object? street = freezed,
    Object? phoneNumber = freezed,
    Object? taxId = freezed,
    Object? invoiceLogoUrl = freezed,
    Object? profilePictureUrl = freezed,
    Object? bankAccountNumber = freezed,
    Object? bankCode = freezed,
    Object? iban = freezed,
    Object? bic = freezed,
    Object? paymentInfo = freezed,
  }) {
    return _then(
      _$CoachInfoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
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
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        taxId: freezed == taxId
            ? _value.taxId
            : taxId // ignore: cast_nullable_to_non_nullable
                  as String?,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CoachInfoImpl implements _CoachInfo {
  const _$CoachInfoImpl({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.postalCode,
    this.houseNumber,
    this.country,
    this.city,
    this.street,
    this.phoneNumber,
    this.taxId,
    this.invoiceLogoUrl,
    this.profilePictureUrl,
    this.bankAccountNumber,
    this.bankCode,
    this.iban,
    this.bic,
    this.paymentInfo,
  });

  factory _$CoachInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoachInfoImplFromJson(json);

  @override
  final String id;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String email;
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
  final String? phoneNumber;
  @override
  final String? taxId;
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
  String toString() {
    return 'CoachInfo(id: $id, firstName: $firstName, lastName: $lastName, email: $email, postalCode: $postalCode, houseNumber: $houseNumber, country: $country, city: $city, street: $street, phoneNumber: $phoneNumber, taxId: $taxId, invoiceLogoUrl: $invoiceLogoUrl, profilePictureUrl: $profilePictureUrl, bankAccountNumber: $bankAccountNumber, bankCode: $bankCode, iban: $iban, bic: $bic, paymentInfo: $paymentInfo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoachInfoImpl &&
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
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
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
                other.paymentInfo == paymentInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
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
    phoneNumber,
    taxId,
    invoiceLogoUrl,
    profilePictureUrl,
    bankAccountNumber,
    bankCode,
    iban,
    bic,
    paymentInfo,
  );

  /// Create a copy of CoachInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoachInfoImplCopyWith<_$CoachInfoImpl> get copyWith =>
      __$$CoachInfoImplCopyWithImpl<_$CoachInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CoachInfoImplToJson(this);
  }
}

abstract class _CoachInfo implements CoachInfo {
  const factory _CoachInfo({
    required final String id,
    required final String firstName,
    required final String lastName,
    required final String email,
    final String? postalCode,
    final String? houseNumber,
    final String? country,
    final String? city,
    final String? street,
    final String? phoneNumber,
    final String? taxId,
    final String? invoiceLogoUrl,
    final String? profilePictureUrl,
    final String? bankAccountNumber,
    final String? bankCode,
    final String? iban,
    final String? bic,
    final String? paymentInfo,
  }) = _$CoachInfoImpl;

  factory _CoachInfo.fromJson(Map<String, dynamic> json) =
      _$CoachInfoImpl.fromJson;

  @override
  String get id;
  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String get email;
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
  String? get phoneNumber;
  @override
  String? get taxId;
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

  /// Create a copy of CoachInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoachInfoImplCopyWith<_$CoachInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ScheduleInfo _$ScheduleInfoFromJson(Map<String, dynamic> json) {
  return _ScheduleInfo.fromJson(json);
}

/// @nodoc
mixin _$ScheduleInfo {
  String get id => throw _privateConstructorUsedError;
  String get coachId => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  DateTime get scheduledAt => throw _privateConstructorUsedError;
  int get dayOfWeek => throw _privateConstructorUsedError;
  String get hourDecimal => throw _privateConstructorUsedError;
  String? get groupId => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get sessionType => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ScheduleInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScheduleInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScheduleInfoCopyWith<ScheduleInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScheduleInfoCopyWith<$Res> {
  factory $ScheduleInfoCopyWith(
    ScheduleInfo value,
    $Res Function(ScheduleInfo) then,
  ) = _$ScheduleInfoCopyWithImpl<$Res, ScheduleInfo>;
  @useResult
  $Res call({
    String id,
    String coachId,
    String studentId,
    DateTime scheduledAt,
    int dayOfWeek,
    String hourDecimal,
    String? groupId,
    String? color,
    String? sessionType,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$ScheduleInfoCopyWithImpl<$Res, $Val extends ScheduleInfo>
    implements $ScheduleInfoCopyWith<$Res> {
  _$ScheduleInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScheduleInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? coachId = null,
    Object? studentId = null,
    Object? scheduledAt = null,
    Object? dayOfWeek = null,
    Object? hourDecimal = null,
    Object? groupId = freezed,
    Object? color = freezed,
    Object? sessionType = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            coachId: null == coachId
                ? _value.coachId
                : coachId // ignore: cast_nullable_to_non_nullable
                      as String,
            studentId: null == studentId
                ? _value.studentId
                : studentId // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduledAt: null == scheduledAt
                ? _value.scheduledAt
                : scheduledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            dayOfWeek: null == dayOfWeek
                ? _value.dayOfWeek
                : dayOfWeek // ignore: cast_nullable_to_non_nullable
                      as int,
            hourDecimal: null == hourDecimal
                ? _value.hourDecimal
                : hourDecimal // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: freezed == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String?,
            sessionType: freezed == sessionType
                ? _value.sessionType
                : sessionType // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ScheduleInfoImplCopyWith<$Res>
    implements $ScheduleInfoCopyWith<$Res> {
  factory _$$ScheduleInfoImplCopyWith(
    _$ScheduleInfoImpl value,
    $Res Function(_$ScheduleInfoImpl) then,
  ) = __$$ScheduleInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String coachId,
    String studentId,
    DateTime scheduledAt,
    int dayOfWeek,
    String hourDecimal,
    String? groupId,
    String? color,
    String? sessionType,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ScheduleInfoImplCopyWithImpl<$Res>
    extends _$ScheduleInfoCopyWithImpl<$Res, _$ScheduleInfoImpl>
    implements _$$ScheduleInfoImplCopyWith<$Res> {
  __$$ScheduleInfoImplCopyWithImpl(
    _$ScheduleInfoImpl _value,
    $Res Function(_$ScheduleInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ScheduleInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? coachId = null,
    Object? studentId = null,
    Object? scheduledAt = null,
    Object? dayOfWeek = null,
    Object? hourDecimal = null,
    Object? groupId = freezed,
    Object? color = freezed,
    Object? sessionType = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ScheduleInfoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        coachId: null == coachId
            ? _value.coachId
            : coachId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _value.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledAt: null == scheduledAt
            ? _value.scheduledAt
            : scheduledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        dayOfWeek: null == dayOfWeek
            ? _value.dayOfWeek
            : dayOfWeek // ignore: cast_nullable_to_non_nullable
                  as int,
        hourDecimal: null == hourDecimal
            ? _value.hourDecimal
            : hourDecimal // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: freezed == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
        sessionType: freezed == sessionType
            ? _value.sessionType
            : sessionType // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ScheduleInfoImpl implements _ScheduleInfo {
  const _$ScheduleInfoImpl({
    required this.id,
    required this.coachId,
    required this.studentId,
    required this.scheduledAt,
    required this.dayOfWeek,
    required this.hourDecimal,
    this.groupId,
    this.color,
    this.sessionType,
    this.createdAt,
    this.updatedAt,
  });

  factory _$ScheduleInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScheduleInfoImplFromJson(json);

  @override
  final String id;
  @override
  final String coachId;
  @override
  final String studentId;
  @override
  final DateTime scheduledAt;
  @override
  final int dayOfWeek;
  @override
  final String hourDecimal;
  @override
  final String? groupId;
  @override
  final String? color;
  @override
  final String? sessionType;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ScheduleInfo(id: $id, coachId: $coachId, studentId: $studentId, scheduledAt: $scheduledAt, dayOfWeek: $dayOfWeek, hourDecimal: $hourDecimal, groupId: $groupId, color: $color, sessionType: $sessionType, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScheduleInfoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.coachId, coachId) || other.coachId == coachId) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.scheduledAt, scheduledAt) ||
                other.scheduledAt == scheduledAt) &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.hourDecimal, hourDecimal) ||
                other.hourDecimal == hourDecimal) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.sessionType, sessionType) ||
                other.sessionType == sessionType) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    coachId,
    studentId,
    scheduledAt,
    dayOfWeek,
    hourDecimal,
    groupId,
    color,
    sessionType,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ScheduleInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScheduleInfoImplCopyWith<_$ScheduleInfoImpl> get copyWith =>
      __$$ScheduleInfoImplCopyWithImpl<_$ScheduleInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScheduleInfoImplToJson(this);
  }
}

abstract class _ScheduleInfo implements ScheduleInfo {
  const factory _ScheduleInfo({
    required final String id,
    required final String coachId,
    required final String studentId,
    required final DateTime scheduledAt,
    required final int dayOfWeek,
    required final String hourDecimal,
    final String? groupId,
    final String? color,
    final String? sessionType,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$ScheduleInfoImpl;

  factory _ScheduleInfo.fromJson(Map<String, dynamic> json) =
      _$ScheduleInfoImpl.fromJson;

  @override
  String get id;
  @override
  String get coachId;
  @override
  String get studentId;
  @override
  DateTime get scheduledAt;
  @override
  int get dayOfWeek;
  @override
  String get hourDecimal;
  @override
  String? get groupId;
  @override
  String? get color;
  @override
  String? get sessionType;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of ScheduleInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScheduleInfoImplCopyWith<_$ScheduleInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
