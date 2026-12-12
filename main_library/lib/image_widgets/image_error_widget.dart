import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class ImageErrorWidget extends StatelessWidget {
  const ImageErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return
        // FittedBox(
        //   fit: BoxFit.fill,
        //   child:
        Container(
      // width: DimensionsHelper.circleAvatarRadius,
      // height: DimensionsHelper.circleAvatarRadius,
      // width: (Get.width / 5) + 17, //+ 17,
      // height: (Get.width / 5) + 17, //+ 17,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(62),
          // Radius.circular(DimensionsHelper.cardRadiusLg),
        ),
        color: Get.textTheme.bodySmall?.color,
      ),
    ).p2();
    // );
  }
}
