import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:main_library/helpers/main_library_constant_helper.dart';
import 'package:main_library/helpers/main_image_asset_helper.dart';

AppBar customAppBar({
  String? title,
  Widget? titleWidget,
  Widget? leading,
  bool? centerTitle,
  List<Widget>? actions,
  Color? backgroundColor,
  double? elevation,
  Color? arrowColor,
  bool? isDarkMode,
  Color? statusBarColor,
}) {
  return AppBar(
    title:
        titleWidget ??
        Text(
          title ?? "",
          style: Get.textTheme.titleSmall?.copyWith(
            fontSize: 16,
            color: Colors.white,
          ),
        ),
    leading:
        leading ??
        IconButton(
          icon: (arrowColor != null)
              ? ImageIcon(
                  AssetImage(
                    MainImageAssetsHelper.icArrowBack24dp,
                    package: MainLibraryConstantHelper.mainLibrary,
                  ),
                  size: 16,
                  color: arrowColor,
                )
              : ImageIcon(
                  AssetImage(
                    MainImageAssetsHelper.icArrowBack24dp,
                    package: MainLibraryConstantHelper.mainLibrary,
                  ),
                  size: 16,
                ),
          onPressed: () => Get.back(),
        ),
    centerTitle: centerTitle ?? true,
    titleTextStyle: Get.textTheme.titleSmall?.copyWith(fontSize: 16),

    backgroundColor:
        backgroundColor ?? Get.theme.primaryColor, // status bar color
    // status bar brightness
    elevation: elevation ?? Get.theme.appBarTheme.elevation,
    actions: actions ?? [],
    systemOverlayStyle: statusBarColor != null
        ? SystemUiOverlayStyle(
            // Status bar color
            statusBarColor:
                statusBarColor ??
                (Get.isDarkMode ? Colors.black : Colors.white),

            // Status bar brightness (optional)
            statusBarIconBrightness: isDarkMode == true
                ? Brightness.dark
                : Brightness.light, // For Android (dark icons)
            statusBarBrightness: isDarkMode == true
                ? Brightness.dark
                : Brightness.light, // For iOS (dark icons)
          )
        : null,
  );
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;

  final Widget? titleWidget;
  final Widget? leading;
  final bool? centerTitle;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double? elevation;
  final Color? arrowColor;
  const CustomAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.centerTitle,
    this.actions,
    this.backgroundColor,
    this.elevation,
    this.arrowColor,
    // super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title:
          titleWidget ??
          Text(
            title ?? "",
            style: Get.textTheme.titleSmall?.copyWith(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
      leading:
          leading ??
          IconButton(
            icon: (arrowColor != null)
                ? ImageIcon(
                    AssetImage(
                      MainImageAssetsHelper.icArrowBack24dp,
                      package: MainLibraryConstantHelper.mainLibrary,
                    ),
                    size: 16,
                    color: arrowColor,
                  )
                : ImageIcon(
                    AssetImage(
                      MainImageAssetsHelper.icArrowBack24dp,
                      package: MainLibraryConstantHelper.mainLibrary,
                    ),
                    size: 16,
                  ),
            onPressed: () => Get.back(),
          ),
      centerTitle: centerTitle ?? true,
      titleTextStyle: Get.textTheme.titleSmall?.copyWith(fontSize: 16),

      backgroundColor:
          backgroundColor ?? Get.theme.primaryColor, // status bar color
      // status bar brightness
      elevation: elevation ?? Get.theme.appBarTheme.elevation,
      actions: actions ?? [],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => throw UnimplementedError();
}
