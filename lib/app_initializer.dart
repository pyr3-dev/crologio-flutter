import 'export.dart';

class AppInitializer {
  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();

    await GetStorage.init();

    // Initialize Logger
    Logger.root.level = Level.ALL; // Defaults to Level.INFO
    Logger.root.onRecord.listen((record) {
      debugPrint('${record.level.name}: ${record.time}: ${record.message}');
      if (record.error != null) {
        debugPrint('Error: ${record.error}');
      }
      if (record.stackTrace != null) {
        debugPrint('StackTrace: ${record.stackTrace}');
      }
    });

    // Initialize GetIt dependencies
    await initDependenciesAppCoreUtils();
    // await dioClient.ensureInitialized();

    // Lock device orientation to portrait mode
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    // Set the status bar color and brightness
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: CrologioTheme.backgroundColorDark,
        systemNavigationBarColor: CrologioTheme.backgroundColorDark,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    // Set the URL strategy to remove the hash symbol (web only)
    if (kIsWeb) {
      setUrlStrategy(PathUrlStrategy());
    }
  }
}
