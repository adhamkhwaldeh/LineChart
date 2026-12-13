import 'package:main_library/themes/theme_builder.dart';
import 'package:main_library/themes/theme_helper.dart';
import 'package:material_ui/material_ui.dart';

class LightTheme {
  /// Builds a light theme [ThemeData] with parameterized color and styling options.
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
    return buildAppTheme(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      primaryDarkColor: primaryDarkColor,
      hintColor: hintColor,
      unselectedWidgetColor: unselectedWidgetColor,
      backgroundColor: backgroundColor,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      textColor: textColor,
      cardColor: cardColor,
      bodySmallColor: bodySmallColor,
      primarySwatch: primarySwatch ?? hexColor2MaterialColor(hexColor: 0xFF62BD79),
      fontFamily: fontFamily,
    );
  }

  /// Default static light theme data instance for backward compatibility.
  static ThemeData get themeData => build();
}
