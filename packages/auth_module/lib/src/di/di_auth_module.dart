import '../../auth_module_export.dart';

Future<void> initDependenciesAuthModule() async {
  // Setup GetIt instance
  final GetIt getIt = GetIt.instance;
  getIt.registerLazySingleton<AuthApiClient>(() => AuthApiClient());
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryRemote());
}

AuthRepository get authRepository => GetIt.I.get<AuthRepository>();
AuthApiClient get authApiClient => GetIt.I.get<AuthApiClient>();
