import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:main_library/helpers/dimensions_helper.dart';
import 'package:main_library/helpers/localization_helper.dart';
import 'package:velocity_x/velocity_x.dart';

enum _SettingsTileType { simple, switchTile }

class CustomSettingsTileMine extends StatelessWidget {
  final String title;
  final int? titleMaxLines;
  final String? subtitle;
  final int? subtitleMaxLines;
  final Widget? leading;
  final Widget? trailing;
  Icon? iosChevron =
      const Icon(CupertinoIcons.forward); // defaultCupertinoForwardIcon,
  // this.iosChevronPadding = defaultCupertinoForwardPadding,
  EdgeInsetsGeometry? iosChevronPadding =
      EdgeInsets.all(DimensionsHelper.paddingSM);
  // final VoidCallback? onTap;
  final VoidCallback? onPressed;
  // final Function(BuildContext context)? onPressed;
  final Function(bool value)? onToggle;
  final bool? switchValue;
  final bool enabled;
  final TextStyle? titleTextStyle;
  final TextStyle? subtitleTextStyle;
  final Color? switchActiveColor;
  final _SettingsTileType _tileType;

  CustomSettingsTileMine({
    super.key,
    required this.title,
    this.titleMaxLines,
    this.subtitle,
    this.subtitleMaxLines,
    this.leading,
    this.trailing,
    this.iosChevron,
    this.iosChevronPadding,
    // @Deprecated('Use onPressed instead') this.onTap,
    this.titleTextStyle,
    this.subtitleTextStyle,
    this.enabled = true,
    this.onPressed,
    this.switchActiveColor,
  })  : _tileType = _SettingsTileType.simple,
        onToggle = null,
        switchValue = null,
        assert(titleMaxLines == null || titleMaxLines > 0),
        assert(subtitleMaxLines == null || subtitleMaxLines > 0);

  CustomSettingsTileMine.switchTile({
    super.key,
    required this.title,
    this.titleMaxLines,
    this.subtitle,
    this.subtitleMaxLines,
    this.leading,
    this.enabled = true,
    this.trailing,
    required this.onToggle,
    required this.switchValue,
    this.titleTextStyle,
    this.subtitleTextStyle,
    this.switchActiveColor,
  })  : _tileType = _SettingsTileType.switchTile,
        // onTap = null,
        onPressed = null,
        iosChevron = null,
        iosChevronPadding = null,
        assert(titleMaxLines == null || titleMaxLines > 0),
        assert(subtitleMaxLines == null || subtitleMaxLines > 0);

  @override
  Widget build(BuildContext context) {
    // if (kIsWeb || Platform.isIOS) {
    //   return iosTile();
    // } else {
    return androidTile();
    // }RR
  }

  // Widget iosTile() {
  //   if (_tileType == _SettingsTileType.switchTile) {
  //     return CupertinoSettingsItem(
  //       enabled: enabled,
  //       type: SettingsItemType.toggle,
  //       label: title,
  //       leading: leading,
  //       switchValue: switchValue,
  //       onToggle: onToggle,
  //       labelTextStyle: titleTextStyle,
  //       switchActiveColor: switchActiveColor,
  //       subtitleTextStyle: subtitleTextStyle,
  //       valueTextStyle: subtitleTextStyle,
  //       iosChevronPadding: EdgeInsets.all(DimensionsHelper.paddingLg),
  //     );
  //   } else {
  //     return CupertinoSettingsItem(
  //       enabled: enabled,
  //       type: SettingsItemType.modal,
  //       label: title,
  //       value: subtitle,
  //       trailing: trailing,
  //       hasDetails: false,
  //       leading: leading,
  //       onPress: onPressed,
  //       labelTextStyle: titleTextStyle,
  //       subtitleTextStyle: subtitleTextStyle,
  //       valueTextStyle: subtitleTextStyle,
  //     );
  //   }
  // }

  Widget androidTile() {
    if (_tileType == _SettingsTileType.switchTile) {
      return Container(
        padding: EdgeInsets.only(
          left: LocalizationHelper.isLTR
              ? DimensionsHelper.paddingLg
              : DimensionsHelper.paddingSM,
          right: LocalizationHelper.isLTR
              ? DimensionsHelper.paddingSM
              : DimensionsHelper.paddingLg,
          top: DimensionsHelper.paddingLg,
          bottom: DimensionsHelper.paddingLg,
        ),
        child: GestureDetector(
          onTap: onPressed,
          child: Row(
            children: [
              leading ?? Container(),
              Expanded(
                child: Text(
                  title,
                  style: titleTextStyle,
                ).p12(),
              ),
              Switch.adaptive(
                value: switchValue ?? false,
                activeColor: Get.theme.primaryColor,
                inactiveTrackColor: Get.textTheme.bodySmall?.color,
                inactiveThumbColor:
                    const Color(0xFFd7dae6), //Get.textTheme.titleSmall.color,
                onChanged: enabled ? onToggle : null,
              ), //.backgroundColor(Colors.black),
            ],
            // return SwitchListTile(
            //   secondary: leading,
            //   value: switchValue,
            //   activeColor: switchActiveColor,
            //   onChanged: enabled ? onToggle : null,
            //   title: Text(title, style: titleTextStyle),
            //   subtitle:
            //       subtitle != null ? Text(subtitle, style: subtitleTextStyle) : null,
            // );
          ),
        ),
      );
    } else {
      // return ListTile(
      //   title: Text(title, style: titleTextStyle),
      //   subtitle:
      //       subtitle != null ? Text(subtitle, style: subtitleTextStyle) : null,
      //   // contentPadding: EdgeInsets.all(0),
      //   leading: leading,
      //   enabled: enabled,
      //   trailing: trailing,
      //   onTap: onTap,
      // );
      return Container(
        // padding: EdgeInsets.all(
        //   DimensionsHelper.paddingLg,
        // ),
        padding: EdgeInsets.only(
          left: LocalizationHelper.isLTR
              ? DimensionsHelper.paddingLg
              : DimensionsHelper.paddingSM,
          right: LocalizationHelper.isLTR
              ? DimensionsHelper.paddingSM
              : DimensionsHelper.paddingLg,
          top: DimensionsHelper.paddingLg,
          bottom: DimensionsHelper.paddingLg,
        ),
        child: GestureDetector(
          onTap: onPressed,
          child: Row(
            children: [
              leading ?? Container(),
              Text(
                title,
                style: titleTextStyle,
              ).p12().expand(),
              trailing ?? Container(),
            ],
            // title: Text(title, style: titleTextStyle),
            // subtitle:
            //     subtitle != null ? Text(subtitle, style: subtitleTextStyle) : null,
            // // contentPadding: EdgeInsets.all(0),
            // leading: leading,
            // enabled: enabled,
            // trailing: trailing,
            // onTap: onTap,
          ),
        ),
      );
    }
  }
}
