import '../../export.dart';

Future<void> initDependenciesAppCoreUtils() async {
  // Setup GetIt instance
  final GetIt getIt = GetIt.instance;
  // Register GetStorageService as a singleton
  getIt.registerLazySingleton<GetStorageService>(() => GetStorageService());
  // Register DioClient as a singleton
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<AuthApiClient>(() => AuthApiClient());
}

GetStorageService get getStorageService => GetIt.I.get<GetStorageService>();
DioClient get dioClient => GetIt.I.get<DioClient>();
AuthApiClient get authApiClient => GetIt.I.get<AuthApiClient>();
