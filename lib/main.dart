import 'package:flutter_localizations/flutter_localizations.dart';

import 'app/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';
import 'common_imports.dart';
import 'core/localization/language_service.dart';
import 'core/storage/hive_initializer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveInitializer.init();
  InitialBinding().dependencies();
  runApp(const ElkoodStoreApp());
}

class ElkoodStoreApp extends StatelessWidget {
  const ElkoodStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      builder: (_, _) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => context.l10n.appTitle,
        theme: AppTheme.light,
        locale: Get.find<LanguageService>().locale.value,
        fallbackLocale: const Locale('en'),
        supportedLocales: LanguageService.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,
      ),
    );
  }
}
