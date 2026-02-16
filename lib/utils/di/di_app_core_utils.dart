import '../../export.dart';

Future<void> initDependenciesAppCoreUtils() async {
  // Setup GetIt instance
  final GetIt getIt = GetIt.instance;
  // Register GetStorageService as a singleton
  getIt.registerLazySingleton<GetStorageService>(() => GetStorageService());
  // Register DioClient as a singleton
  getIt.registerSingletonAsync<DioClient>(() async {
    final client = DioClient();
    await client.init();
    return client;
  });
  getIt.registerLazySingleton<AuthApiClient>(() => AuthApiClient());
  getIt.registerLazySingleton<CoachDashboardApiClient>(
    () => CoachDashboardApiClient(),
  );
  getIt.registerLazySingleton<ClubApiClient>(() => ClubApiClient());
  getIt.registerLazySingleton<InvoiceApiClient>(() => InvoiceApiClient());
  getIt.registerLazySingleton<NotificationApiClient>(
    () => NotificationApiClient(),
  );
  getIt.registerLazySingleton<MessageApiClient>(() => MessageApiClient());
  getIt.registerLazySingleton<SocketService>(() => SocketService());
}

GetStorageService get getStorageService => GetIt.I.get<GetStorageService>();
DioClient get dioClient => GetIt.I.get<DioClient>();
AuthApiClient get authApiClient => GetIt.I.get<AuthApiClient>();
CoachDashboardApiClient get coachDashboardApiClient =>
    GetIt.I.get<CoachDashboardApiClient>();
ClubApiClient get clubApiClient => GetIt.I.get<ClubApiClient>();
InvoiceApiClient get invoiceApiClient => GetIt.I.get<InvoiceApiClient>();
NotificationApiClient get notificationApiClient =>
    GetIt.I.get<NotificationApiClient>();
MessageApiClient get messageApiClient => GetIt.I.get<MessageApiClient>();
SocketService get socketService => GetIt.I.get<SocketService>();
