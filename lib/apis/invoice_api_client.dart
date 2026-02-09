import 'dart:io';
import 'package:crologio/export.dart';

class InvoiceApiClient {
  final _log = Logger('InvoiceApiClient');

  Future<List<InvoiceResponse>> fetchInvoicesByCoachId(String coachId) async {
    try {
      _log.info('InvoiceApiClient: Fetching invoices for coach: $coachId');

      final response = await dioClient.dio.post(
        '${ApiConstants.fetchInvoicesByCoachId}/$coachId',
      );

      _log.info('InvoiceApiClient: Response status: ${response.statusCode}');

      final List<dynamic> data = response.data;
      final invoices = data
          .map((json) => InvoiceResponse.fromJson(json as Map<String, dynamic>))
          .toList();

      _log.info('InvoiceApiClient: ${invoices.length} invoices fetched');
      return invoices;
    } on DioException catch (e) {
      _log.severe('InvoiceApiClient: Error fetching invoices', e);
      handleDioError(e);
      rethrow;
    }
  }

  Future<UserResponse> fetchUserById(String userId) async {
    try {
      _log.info('InvoiceApiClient: Fetching user data for: $userId');

      final response = await dioClient.dio.get(
        '${ApiConstants.fetchUserById}/$userId',
      );

      _log.info('InvoiceApiClient: User data fetched - ${response.statusCode}');
      return UserResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      _log.severe('InvoiceApiClient: Error fetching user data', e);
      handleDioError(e);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> updateUserById(
    String userId,
    Map<String, dynamic> data,
  ) async {
    try {
      _log.info('InvoiceApiClient: Updating user data for: $userId');

      final response = await dioClient.dio.patch('/user/$userId', data: data);

      _log.info('InvoiceApiClient: User data updated - ${response.statusCode}');
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      _log.severe('InvoiceApiClient: Error updating user data', e);
      handleDioError(e);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> uploadInvoiceLogo(String filePath) async {
    try {
      _log.info('InvoiceApiClient: Uploading invoice logo');

      final file = File(filePath);
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          filePath,
          filename: file.path.split('/').last,
        ),
      });

      final response = await dioClient.dio.post(
        ApiConstants.invoiceLogoUpload,
        data: formData,
      );

      _log.info('InvoiceApiClient: Logo uploaded - ${response.statusCode}');
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      _log.severe('InvoiceApiClient: Error uploading logo', e);
      handleDioError(e);
      rethrow;
    }
  }

  Future<void> sendInvoiceEmail(String invoiceId) async {
    try {
      _log.info('InvoiceApiClient: Sending invoice email for: $invoiceId');

      final response = await dioClient.dio.post(
        ApiConstants.sendInvoiceEmail,
        data: {'invoiceId': invoiceId},
      );

      _log.info(
        'InvoiceApiClient: Invoice email sent - ${response.statusCode}',
      );
    } on DioException catch (e) {
      _log.severe('InvoiceApiClient: Error sending invoice email', e);
      handleDioError(e);
      rethrow;
    }
  }

  Future<void> markInvoiceAsPaid(String invoiceId) async {
    try {
      _log.info('InvoiceApiClient: Marking invoice as paid: $invoiceId');

      final response = await dioClient.dio.patch(
        '${ApiConstants.markInvoiceAsPaid}/$invoiceId',
      );

      _log.info(
        'InvoiceApiClient: Invoice marked as paid - ${response.statusCode}',
      );
    } on DioException catch (e) {
      _log.severe('InvoiceApiClient: Error marking invoice as paid', e);
      handleDioError(e);
      rethrow;
    }
  }
}
