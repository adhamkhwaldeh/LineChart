import 'package:enpal_assignment/components/home_page.dart';
import 'package:enpal_assignment/di/di.dart';
import 'package:enpal_assignment/di/env.dart';
import 'package:enpal_assignment/get_localization/base_l10s.dart';
import 'package:enpal_assignment/get_localization/messages_translations.dart';
import 'package:enpal_assignment/repositories/general_repository.dart';
import 'package:enpal_assignment/themes/app_light_theme.dart';
import 'package:enpal_assignment/themes/app_dark_theme.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:main_library/base/status_bar_hook.dart';
import 'package:main_library/themes/theme_helper.dart' as ThemeHelper;
import 'package:sizer/sizer.dart';

class AppComponent extends StatelessWidget {
  const AppComponent({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    var generalRepository = getIt<GeneralRepository>();
    return Sizer(
      builder: (context, orientation, deviceType) => GetMaterialApp(
        translations: MessagesTranslations(), // your translations
        supportedLocales: const [Locale('en'), Locale('ar'), Locale('de')],

        locale: Get.deviceLocale,

        fallbackLocale: const Locale('en'),
        enableLog: true,
        themeMode: ThemeHelper.modeFor(generalRepository.isDarkTheme()),
        theme: AppLightTheme.themeData,
        darkTheme: AppDarkTheme.themeData,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        debugShowCheckedModeBanner: Env.data.debugShowCheckedModeBanner,
        debugShowMaterialGrid: Env.data.debugShowMaterialGrid,
        navigatorObservers: [
          GetObserver(),
          NavigatorObserver(),
          RouteObserver(),
        ],
        title: BaseL10S.testApp.tr,

        home: const HomePage(),
      ),
    );
  }
}
