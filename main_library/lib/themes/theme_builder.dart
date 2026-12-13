import 'package:flutter/services.dart';
import 'package:main_library/themes/theme_helper.dart';
import 'package:material_ui/material_ui.dart';

/// Generalized theme builder function that creates a [ThemeData] dynamically
/// without storing static sub-themes like [TextTheme], [AppBarTheme], [InputDecorationTheme], etc.
ThemeData buildAppTheme({
  required Brightness brightness,
  required Color primaryColor,
  required Color primaryDarkColor,
  required Color hintColor,
  required Color unselectedWidgetColor,
  required Color backgroundColor,
  required Color scaffoldBackgroundColor,
  required Color textColor,
  required Color cardColor,
  required Color bodySmallColor,
  MaterialColor? primarySwatch,
  String fontFamily = "NeueHaasDisplay",
  Color? appBarBackgroundColor,
  Color? appBarTitleColor,
  Color? appBarIconColor,
  Color? titleSmallColor,
  Color? iconColor,
  SystemUiOverlayStyle? systemOverlayStyle,
}) {
  final isDark = brightness == Brightness.dark;
  final effectiveSwatch =
      primarySwatch ?? hexColor2MaterialColor(color: primaryColor);
  final effectiveAppBarBg =
      appBarBackgroundColor ?? (isDark ? backgroundColor : primaryColor);
  final effectiveAppBarTitleColor =
      appBarTitleColor ?? (isDark ? textColor : Colors.white);
  final effectiveAppBarIcon = appBarIconColor ?? Colors.white;
  final effectiveTitleSmallColor =
      titleSmallColor ?? (isDark ? Colors.white : const Color(0xFFAAADC3));
  final effectiveIconColor = iconColor ?? Colors.white;

  final textTheme = TextTheme(
    bodyLarge: TextStyle(color: textColor),
    bodyMedium: TextStyle(color: textColor),
    labelLarge: TextStyle(color: textColor),
    bodySmall: TextStyle(color: bodySmallColor),
    titleMedium: TextStyle(
      fontFamily: fontFamily,
      color: textColor,
      fontWeight: FontWeight.w500,
      fontSize: 15,
    ),
    titleSmall: TextStyle(
      fontSize: 15,
      color: effectiveTitleSmallColor,
      fontWeight: FontWeight.w500,
      fontFamily: fontFamily,
    ),
    displayLarge: TextStyle(color: textColor),
    displayMedium: TextStyle(color: textColor),
    displaySmall: TextStyle(color: textColor),
    headlineMedium: TextStyle(color: textColor),
    headlineSmall: TextStyle(
      color: textColor,
      fontFamily: "Aeonik",
      fontWeight: FontWeight.w500,
      fontSize: 25,
    ),
    titleLarge: TextStyle(
      fontFamily: "Aeonik",
      fontSize: 23,
      fontWeight: FontWeight.bold,
      color: textColor,
    ),
  );

  final inputDecorationTheme = InputDecorationTheme(
    labelStyle: textTheme.titleMedium?.copyWith(
      color: textColor,
      fontWeight: FontWeight.w500,
    ),
    hintStyle: textTheme.titleMedium?.copyWith(
      color: textColor.withValues(alpha: 0.5607843137254902),
      fontWeight: FontWeight.w500,
    ),
    errorStyle: textTheme.titleMedium?.copyWith(
      color: Colors.redAccent,
      fontSize: 11,
      fontWeight: FontWeight.w500,
    ),
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(
        color: primaryColor.withValues(alpha: 0.5),
        width: 1,
      ),
    ),
    enabledBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: Color(0xFFF8F8FC), width: 1),
    ),
    focusedErrorBorder: const UnderlineInputBorder(
      borderSide: BorderSide(
        color: Colors.red,
        width: 0.2,
        style: BorderStyle.none,
      ),
      borderRadius: BorderRadius.all(
        Radius.circular(0.5),
      ),
    ),
    alignLabelWithHint: true,
    contentPadding: const EdgeInsets.fromLTRB(0, 0, 0, 12),
  );

  final appBarTheme = AppBarTheme(
    backgroundColor: effectiveAppBarBg,
    elevation: 2,
    systemOverlayStyle: systemOverlayStyle ??
        const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.dark,
        ),
    centerTitle: true,
    iconTheme: IconThemeData(color: effectiveAppBarIcon),
    actionsIconTheme: IconThemeData(color: effectiveAppBarIcon),
    titleTextStyle: textTheme.titleMedium?.copyWith(
      color: effectiveAppBarTitleColor,
    ),
    toolbarTextStyle: textTheme.titleMedium?.copyWith(
      color: effectiveAppBarTitleColor,
    ),
  );

  final buttonTheme = ButtonThemeData(
    height: 48,
    padding: const EdgeInsets.only(left: 24, right: 24),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(28),
    ),
    splashColor: Colors.transparent,
  );

  return ThemeData(
    brightness: brightness,
    primaryColor: primaryColor,
    primaryColorDark: primaryDarkColor,
    hintColor: hintColor,
    appBarTheme: appBarTheme,
    buttonTheme: buttonTheme,
    scaffoldBackgroundColor: scaffoldBackgroundColor,
    unselectedWidgetColor: unselectedWidgetColor,
    fontFamily: fontFamily,
    inputDecorationTheme: inputDecorationTheme,
    cardColor: cardColor,
    iconTheme: IconThemeData(color: effectiveIconColor),
    textTheme: textTheme,
    colorScheme: ColorScheme.fromSwatch(primarySwatch: effectiveSwatch).copyWith(
      surface: backgroundColor,
      onSurface: const Color(0xFF2e2e2e),
      primary: primaryColor,
      onPrimary: const Color(0xFFeeeeee),
      brightness: brightness,
    ),
  );
}
