import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:main_library/helpers/dimensions_helper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:getwidget/getwidget.dart';

import 'package:get/get.dart';
import 'package:main_library/helpers/main_image_asset_helper.dart';
import 'package:main_library/get_localization/base_l10s.dart';
import 'package:velocity_x/velocity_x.dart';

class ImagePickerBottomSheet extends HookWidget {
  final Function(bool isGallery) onImageSelect;
  const ImagePickerBottomSheet({super.key, required this.onImageSelect});
  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          color: Colors.transparent,
          child: GFCard(
            // height: 2 * MediaQuery.of(context).size.height / 10,
            boxFit: BoxFit.fitWidth,
            margin: EdgeInsets.zero,
            // backgroundColor: Colors.transparent,
            // color: Colors.transparent,
            showOverlayImage: false,
            imageOverlay: AssetImage(
              MainImageAssetsHelper.icArrowBack24dp,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.zero,
                top: Radius.circular(DimensionsHelper.cardRadiusXLg),
              ),
            ),
            content: Column(
              children: [
                GestureDetector(
                  child: Text(
                    BaseL10S.gallery.tr,
                    // style: TextStyle(fontFamily: 'Montserrat', fontSize: 20.0),
                    style: Get.textTheme.titleLarge?.copyWith(
                      color: Colors.grey,
                    ),
                  ).centered().p(DimensionsHelper.paddingLg),
                  onTap: () {
                    onImageSelect.call(true);
                  },
                ),
                GestureDetector(
                  child: Text(
                    BaseL10S.camera.tr,
                    // style: TextStyle(fontFamily: 'Montserrat', fontSize: 20.0),
                    style: Get.textTheme.titleLarge?.copyWith(
                      color: Colors.grey,
                    ),
                  ).centered().p(DimensionsHelper.paddingLg),
                  onTap: () {
                    onImageSelect.call(false);
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
