import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:school/detailes/calculate.dart';
import 'package:school/language/language.dart';
import 'package:school/screens/splash_screen.dart';
import 'package:school/servers/data_base.dart';
import 'package:school/theme/app_theme.dart';
import 'package:school/widgets/providers.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:window_manager/window_manager.dart';

final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();
void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  app(args);
}

void app(List<String> args) async {
  if (args.contains('multi_window')) {
    final index = args.indexOf('multi_window');
    final windowId = int.parse(args[index + 1]);
    await windowManager.ensureInitialized();
    runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Calculator(windowId: windowId),
      ),
    );
  } else {
    await windowManager.ensureInitialized();
    WindowOptions mainOptions = const WindowOptions(
      minimumSize: Size(600, 600),
      center: true,
      titleBarStyle: TitleBarStyle.normal,
    );

    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    await windowManager.waitUntilReadyToShow(mainOptions, () async {
      await windowManager.setMinimumSize(const Size(600, 600));
      await windowManager.show();
      await windowManager.focus();
      await windowManager.setPreventClose(false);
    });

    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ClassProvider()),
          ChangeNotifierProvider(create: (_) => StudentProvider()),
          ChangeNotifierProvider(create: (_) => HomeProvider()),
        ],
        child: MyApp(),
      ),
    );
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _language;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      final Locale loadedLocale = await _loadLanguage();

      final themeMode = await _loadThemeFromDb();

      Get.changeThemeMode(themeMode);
      setState(() {
        _language = loadedLocale;

        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<ThemeMode> _loadThemeFromDb() async {
    final db = DBstudents();
    final theme = await db.getFromColumn(table: 'users', column: 'theme');
    if (theme.isEmpty || theme.first['theme'] == null) return ThemeMode.light;

    return theme.first['theme'] == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  Future<Locale> _loadLanguage() async {
    final db = DBstudents();
    final result = await db.getFromColumn(table: 'users', column: 'language');

    if (result.isEmpty ||
        result.first['language'] == null ||
        result.first['language'] == '') {
      return const Locale('en', 'US');
    }

    String langCode = result.first['language'];
    switch (langCode) {
      case 'fa':
        return const Locale('fa', 'IR');
      case 'ar':
        return const Locale('ar', 'SA');
      case 'ps':
        return const Locale('ps', 'AF');
      default:
        return const Locale('en', 'US');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'School App',

      theme: AppTheme.getLightTheme(),
      darkTheme: AppTheme.getDarkTheme(),
      translations: Language(),
      locale: _language,
      fallbackLocale: const Locale('en', 'US'),
      home: const SplashScreen(),
    );
  }
}
