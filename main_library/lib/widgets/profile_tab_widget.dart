import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:main_library/helpers/main_image_asset_helper.dart';
import 'package:main_library/helpers/main_library_constant_helper.dart';
import 'package:velocity_x/velocity_x.dart';

class ProfileTabWidget extends StatelessWidget {
  final String title;
  final GestureTapCallback onTap;
  final bool isDark;
  const ProfileTabWidget({
    super.key,
    required this.title,
    required this.onTap,
    this.isDark = true,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Get.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: 16,
    );

    final textStyleGrey = Get.textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: 16,
    );

    final cellPadding = 12.0;
    final cellPaddingLR = 8.0;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: Text(title.tr, style: isDark ? textStyle : textStyleGrey),
            ),
            Flexible(
              flex: 0,
              child: ImageIcon(
                AssetImage(
                  MainImageAssetsHelper.icArrowForward24dp,
                  package: MainLibraryConstantHelper.mainLibrary,
                ),
                size: 12,
                color: Get.textTheme.titleMedium?.color,
              ),
            ),
          ],
        ),
      ),
    ).pOnly(
      left: cellPaddingLR,
      right: cellPaddingLR - 8,
      top: cellPadding,
      bottom: cellPadding,
    );
  }
}
