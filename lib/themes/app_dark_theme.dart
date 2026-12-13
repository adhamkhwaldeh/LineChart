import 'package:main_library/themes/dark_theme.dart';
import 'package:material_ui/material_ui.dart';

class AppDarkTheme {
  /// Builds customizable dark theme for the application.
  static ThemeData build({
    Color primaryColor = const Color.fromARGB(255, 1, 25, 46),
    Color primaryDarkColor = const Color.fromARGB(255, 1, 25, 46),
    Color hintColor = const Color(0xffaaaaaa),
    Color unselectedWidgetColor = const Color(0xffcccccc),
    Color backgroundColor = const Color(0xFF283350),
    Color scaffoldBackgroundColor = const Color(0xFF283350),
    Color textColor = Colors.white,
    Color cardColor = const Color(0xFF283350),
    Color bodySmallColor = const Color(0xFFF7F8FC),
    MaterialColor? primarySwatch,
    String fontFamily = "NeueHaasDisplay",
  }) {
    return DarkTheme.build(
      primaryColor: primaryColor,
      primaryDarkColor: primaryDarkColor,
      hintColor: hintColor,
      unselectedWidgetColor: unselectedWidgetColor,
      backgroundColor: backgroundColor,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      textColor: textColor,
      cardColor: cardColor,
      bodySmallColor: bodySmallColor,
      primarySwatch: primarySwatch,
      fontFamily: fontFamily,
    );
  }

  /// Default static dark theme instance for backward compatibility.
  static ThemeData get themeData => build();
}
