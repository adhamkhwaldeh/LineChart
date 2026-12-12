import 'package:main_library/widgets/separator_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:settings_ui/settings_ui.dart';

// ignore: must_be_immutable
class CustomSettingsSection extends AbstractSettingsSection {
  //AbstractSection{
  final String? title;
  final List<CustomSettingsTile> tiles;
  final bool showBottomDivider;
  TextStyle? titleTextStyle;

  CustomSettingsSection({
    super.key,
    required this.tiles,
    this.title,
    this.showBottomDivider = true,
    this.titleTextStyle,
  }); // : super(key: key, title: title);

  @override
  Widget build(BuildContext context) {
    // if (kIsWeb || Platform.isIOS)
    //   return iosSection();
    // else if (Platform.isAndroid)
    //   return androidSection(context);
    // else
    return androidSection(context);
  }

  // Widget iosSection() {
  //   return CustomeCupertinoSettingsSection(
  //     tiles,
  //     header: title == null ? null : Text(title ?? "", style: titleTextStyle),
  //   );
  // }

  Widget androidSection(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      title == null
          ? Container()
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                title ?? "",
                style: titleTextStyle ??
                    TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Aeonik",
                    ),
              ),
            ),
      ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: tiles.length,
        separatorBuilder: (BuildContext context, int index) => divider,
        itemBuilder: (BuildContext context, int index) {
          return tiles[index];
        },
      ),
      if (showBottomDivider) divider
    ]);
  }
}
