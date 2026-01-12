import 'package:app_core_utils/src/network/api_client.dart';
import 'package:app_core_utils/src/services/get_storage_service.dart';
import 'package:get_it/get_it.dart';

Future<void> initDependenciesAppCoreUtils() async {
  // Setup GetIt instance
  final GetIt getIt = GetIt.instance;
  // Register GetStorageService as a singleton
  getIt.registerLazySingleton<GetStorageService>(() => GetStorageService());
  // Register DioClient as a singleton
  getIt.registerLazySingleton<DioClient>(() => DioClient());
}

GetStorageService get getStorageService => GetIt.I.get<GetStorageService>();
DioClient get dioClient => GetIt.I.get<DioClient>();
