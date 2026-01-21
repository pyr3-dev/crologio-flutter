import 'package:crologio/apis/dashboard_api_client.dart';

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
  // getIt.registerLazySingleton<DashboardApiClient>(() => DashboardApiClient());
}

GetStorageService get getStorageService => GetIt.I.get<GetStorageService>();
DioClient get dioClient => GetIt.I.get<DioClient>();
AuthApiClient get authApiClient => GetIt.I.get<AuthApiClient>();
// DashboardApiClient get dashboardApiClient => GetIt.I.get<DashboardApiClient>();
