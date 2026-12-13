import 'package:main_library/themes/theme_builder.dart';
import 'package:main_library/themes/theme_helper.dart';
import 'package:material_ui/material_ui.dart';

class DarkTheme {
  /// Builds a dark theme [ThemeData] with parameterized color and styling options.
  static ThemeData build({
    Color primaryColor = const Color(0xFF246BB3),
    Color primaryDarkColor = const Color(0xFF2D8CDD),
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
    return buildAppTheme(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      primaryDarkColor: primaryDarkColor,
      hintColor: hintColor,
      unselectedWidgetColor: unselectedWidgetColor,
      backgroundColor: backgroundColor,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      textColor: textColor,
      cardColor: cardColor,
      bodySmallColor: bodySmallColor,
      primarySwatch: primarySwatch ?? hexColor2MaterialColor(hexColor: 0xFF246BB3),
      fontFamily: fontFamily,
    );
  }

  /// Default static dark theme data instance for backward compatibility.
  static ThemeData get themeData => build();
}
