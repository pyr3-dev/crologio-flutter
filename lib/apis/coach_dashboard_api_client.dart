//lib/apis/coach_dashboard_api_client.dart
import 'package:crologio/models/dashboard/schedule_response.dart';
import 'package:crologio/models/coach/coach_student_response.dart';
import '../../export.dart';

class CoachDashboardApiClient {
  final _log = Logger('CoachDashboardApiClient');

  Future<List<ScheduleResponse>> getSchedules() async {
    try {
      _log.info('CoachDashboardApiClient: Fetching schedules');

      final response = await dioClient.dio.get(ApiConstants.getSchedules);

      _log.info('CoachDashboardApiClient: Schedules fetched successfully');

      final List<dynamic> data = response.data;
      return data.map((json) => ScheduleResponse.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to fetch schedules');
    }
  }

  // For single schedule
  Future<ScheduleResponse> addSingleSchedule({
    required String coachId,
    required List<String> studentIds,
    required DateTime date,
    String? timezone,
  }) async {
    try {
      _log.info('CoachDashboardApiClient: Adding single schedule');

      final response = await dioClient.dio.post(
        ApiConstants.addSchedule,
        data: {
          'coachId': coachId,
          'studentId': studentIds, // singular field name
          'date': date.toIso8601String(),
          'timezone': timezone ?? DateTime.now().toLocal().timeZoneName,
        },
      );

      final List dataList = response.data['data'] as List;
      if (dataList.isEmpty) {
        throw ApiException('No schedule returned from server');
      }

      final scheduleJson = dataList.first['schedule'] as Map<String, dynamic>;
      return ScheduleResponse.fromJson(scheduleJson);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    }
  }

  // For recurring schedule
  Future<List<ScheduleResponse>> addRecurringSchedule({
    required String coachId,
    required List<String> studentIds,
    required DateTime startDate,
    required DateTime endDate,
    required int hour,
    String? timezone,
  }) async {
    try {
      _log.info('CoachDashboardApiClient: Adding recurring schedule');

      final response = await dioClient.dio.post(
        ApiConstants.addSchedules,
        data: {
          'coachId': coachId,
          'studentIds': studentIds, // plural field name
          'startDate': startDate.toIso8601String(),
          'endDate': endDate.toIso8601String(),
          'hour': hour,
          'timezone': timezone ?? DateTime.now().toLocal().timeZoneName,
        },
      );

      final List dataList = response.data['data'] as List;
      if (dataList.isEmpty) {
        throw ApiException('No schedules returned from server');
      }

      // Convert all schedules in the batch
      return dataList
          .map(
            (item) => ScheduleResponse.fromJson(
              item['schedule'] as Map<String, dynamic>,
            ),
          )
          .toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    }
  }

  Future<void> deleteSchedule(String scheduleId) async {
    try {
      _log.info('CoachDashboardApiClient: Deleting schedule');

      await dioClient.dio.delete('${ApiConstants.deleteSchedule}/$scheduleId');

      _log.info('CoachDashboardApiClient: Schedule deleted successfully');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to delete schedule');
    }
  }

  Future<List<Vacation>> getVacations() async {
    try {
      _log.info('CoachDashboardApiClient: Fetching vacations');

      final response = await dioClient.dio.get(ApiConstants.getVacations);

      _log.info('CoachDashboardApiClient: Vacations fetched successfully');

      final List<dynamic> data = response.data;
      return data.map((json) => Vacation.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to fetch vacations');
    }
  }

  Future<List<Student>> getStudents() async {
    try {
      _log.info('StudentApiClient: Fetching students');

      final response = await dioClient.dio.get(ApiConstants.getStudents);

      _log.info('StudentApiClient: Students fetched successfully');

      final List<dynamic> data = response.data;
      return data.map((json) => Student.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('StudentApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch students');
    }
  }

  Future<List<CoachStudent>> getCoachStudents() async {
    try {
      _log.info('CoachDashboardApiClient: Fetching coach students');

      final response = await dioClient.dio.get(ApiConstants.getStudents);

      _log.info('CoachDashboardApiClient: Coach students fetched successfully');

      final List<dynamic> data = response.data;
      return data.map((json) => CoachStudent.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to fetch students');
    }
  }

  Future<List<StudentData>> getStudentsData(List<String> studentIds) async {
    try {
      _log.info('CoachDashboardApiClient: Fetching students data');

      final response = await dioClient.dio.post(
        ApiConstants.getStudentsData,
        data: studentIds,
      );

      _log.info('CoachDashboardApiClient: Students data fetched successfully');

      final List<dynamic> data = response.data;
      return data.map((json) => StudentData.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to fetch students data');
    }
  }

  Future<List<CoachGroup>> getGroups() async {
    try {
      _log.info('CoachDashboardApiClient: Fetching groups');

      final response = await dioClient.dio.get(ApiConstants.getGroups);

      _log.info('CoachDashboardApiClient: Groups fetched successfully');

      final List<dynamic> data = response.data;
      return data.map((json) => CoachGroup.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to fetch groups');
    }
  }

  Future<DashboardStats> getSummary(String userId) async {
    try {
      _log.info('StudentApiClient: Fetching summary');

      final response = await dioClient.dio.get(
        '${ApiConstants.getSummary}/$userId',
      );

      _log.info('StudentApiClient: Summary fetched successfully');
      return DashboardStats.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('StudentApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch summary');
    }
  }

  Future<Invoice> createInvoiceForSchedule(String scheduleId) async {
    try {
      _log.info('InvoiceApiClient: Creating invoice');

      final response = await dioClient.dio.post(
        '${ApiConstants.createInvoiceForScheduleId}/$scheduleId',
      );

      _log.info('InvoiceApiClient: Invoice created successfully');
      return Invoice.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('InvoiceApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to create invoice');
    }
  }

  Future<Invoice> markAsPaid(String invoiceId) async {
    try {
      _log.info('InvoiceApiClient: Marking invoice as paid');

      final response = await dioClient.dio.patch(
        '${ApiConstants.markAsPaid}/$invoiceId',
      );

      _log.info('InvoiceApiClient: Invoice marked as paid');
      return Invoice.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('InvoiceApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to mark invoice as paid');
    }
  }

  Future<void> sendInvoice(String invoiceId) async {
    try {
      _log.info('InvoiceApiClient: Sending invoice');

      await dioClient.dio.post(
        ApiConstants.sendEmail,
        data: {'invoiceId': invoiceId},
      );

      _log.info('InvoiceApiClient: Invoice sent successfully');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('InvoiceApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to send invoice');
    }
  }

  Future<FreetimeSlot> createFreetime(DateTime date) async {
    try {
      _log.info('FreetimeApiClient: Creating freetime');

      final response = await dioClient.dio.post(
        ApiConstants.freetimeSlots,
        data: {'date': date.toIso8601String()},
      );

      _log.info('FreetimeApiClient: Freetime created successfully');
      return FreetimeSlot.fromJson(response.data);
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('FreetimeApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to create freetime');
    }
  }

  Future<void> deleteFreetime(String freetimeId) async {
    try {
      _log.info('FreetimeApiClient: Deleting freetime');

      await dioClient.dio.delete('${ApiConstants.freetimeSlots}/$freetimeId');

      _log.info('FreetimeApiClient: Freetime deleted successfully');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('FreetimeApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to delete freetime');
    }
  }

  Future<List<FreetimeSlot>> getFreetimesByMonth(int year, int month) async {
    try {
      _log.info('FreetimeApiClient: Fetching freetimes');

      final response = await dioClient.dio.get(
        ApiConstants.freetimeSlotsMonth,
        queryParameters: {'year': year, 'month': month, 'order': 'asc'},
      );

      _log.info('FreetimeApiClient: Freetimes fetched successfully');

      final data = response.data['items'] as List<dynamic>;
      return data.map((json) => FreetimeSlot.fromJson(json)).toList();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe('FreetimeApiClient: Unexpected error: $e', e, stackTrace);
      throw ApiException('Failed to fetch freetimes');
    }
  }

  Future<void> deleteStudent(String studentId) async {
    try {
      _log.info('CoachDashboardApiClient: Deleting student');

      await dioClient.dio.delete('${ApiConstants.deleteStudent}/$studentId');

      _log.info('CoachDashboardApiClient: Student deleted successfully');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to delete student');
    }
  }

  Future<void> deleteGroupSessions(List<String> scheduleIds) async {
    try {
      _log.info('CoachDashboardApiClient: Deleting group sessions');

      await dioClient.dio.post(
        ApiConstants.deleteGroupSessions,
        data: scheduleIds,
      );

      _log.info('CoachDashboardApiClient: Group sessions deleted successfully');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to delete group sessions');
    }
  }

  Future<void> updateGroupColor({
    required String groupId,
    required String newColor,
  }) async {
    try {
      _log.info('CoachDashboardApiClient: Updating group color');

      await dioClient.dio.put(
        ApiConstants.updateColorOfGroup,
        data: {'groupId': groupId, 'newColor': newColor},
      );

      _log.info('CoachDashboardApiClient: Group color updated successfully');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to update group color');
    }
  }

  Future<String> generateQRCode(String endpoint) async {
    try {
      _log.info('CoachDashboardApiClient: Generating QR code');

      final response = await dioClient.dio.get(endpoint);

      _log.info('CoachDashboardApiClient: QR code generated successfully');

      return response.data.toString();
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to generate QR code');
    }
  }

  Future<void> sendInviteLink({
    required String studentEmail,
    required String inviteLink,
  }) async {
    try {
      _log.info('CoachDashboardApiClient: Sending invite link');

      await dioClient.dio.post(
        ApiConstants.sendInviteLink,
        data: {'studentEmail': studentEmail, 'inviteLink': inviteLink},
      );

      _log.info('CoachDashboardApiClient: Invite link sent successfully');
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to send invite link');
    }
  }

  Future<void> createProfileChangeRequest({
    required String receiverId,
    required String message,
  }) async {
    try {
      _log.info('CoachDashboardApiClient: Creating profile change request');

      await dioClient.dio.post(
        ApiConstants.createProfileChangeRequest,
        data: {'receiverId': receiverId, 'message': message},
      );

      _log.info(
        'CoachDashboardApiClient: Profile change request created successfully',
      );
    } on DioException catch (e) {
      handleDioError(e);
      rethrow;
    } catch (e, stackTrace) {
      _log.severe(
        'CoachDashboardApiClient: Unexpected error: $e',
        e,
        stackTrace,
      );
      throw ApiException('Failed to send notification');
    }
  }
}
