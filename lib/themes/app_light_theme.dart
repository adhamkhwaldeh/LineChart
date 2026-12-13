import 'package:main_library/themes/light_theme.dart';
import 'package:material_ui/material_ui.dart';

class AppLightTheme {
  /// Builds customizable light theme for the application.
  static ThemeData build({
    Color primaryColor = const Color(0xFF2D8CFF),
    Color primaryDarkColor = const Color(0xFF2D8CDD),
    Color hintColor = const Color(0xffaaaaaa),
    Color unselectedWidgetColor = const Color(0xffcccccc),
    Color backgroundColor = Colors.white,
    Color scaffoldBackgroundColor = Colors.white,
    Color textColor = const Color(0xFF283350),
    Color cardColor = Colors.white,
    Color bodySmallColor = const Color(0xFFF7F8FC),
    MaterialColor? primarySwatch,
    String fontFamily = "NeueHaasDisplay",
  }) {
    return LightTheme.build(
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

  /// Default static light theme instance for backward compatibility.
  static ThemeData get themeData => build();
}
