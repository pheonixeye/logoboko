import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:logoboko/firebase_options.dart';
import 'package:logoboko/providers/_main.dart';
import 'package:logoboko/providers/px_theme.dart';
import 'package:logoboko/router/router.dart';
import 'package:logoboko/services/hive_service.dart';
import 'package:logoboko/utils/app_theme.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('en');

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await HiveService().init();

  runApp(const AppProvider());
}

class AppProvider extends StatelessWidget {
  const AppProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providers,
      child: const MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = Provider.of<AppRouter>(context, listen: false).router;
    return Consumer<PxTheme>(
      builder: (context, t, _) {
        EasyLoading.instance
          ..loadingStyle = t.isDarkTheme
              ? EasyLoadingStyle.light
              : EasyLoadingStyle.dark
          ..indicatorType = EasyLoadingIndicatorType.fadingCircle
          ..maskType = EasyLoadingMaskType.none
          ..toastPosition = EasyLoadingToastPosition.bottom
          ..textStyle = t.isDarkTheme
              ? AppThemeLight.theme.textTheme.labelSmall
              : AppThemeDark.theme.textTheme.labelSmall
          ..displayDuration = const Duration(seconds: 2)
          ..animationDuration = const Duration(milliseconds: 200);
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'LogoBoko',
          themeMode: t.mode,
          theme: AppThemeLight.theme,
          darkTheme: AppThemeDark.theme,
          routerConfig: router,
          builder: EasyLoading.init(),
        );
      },
    );
  }
}
