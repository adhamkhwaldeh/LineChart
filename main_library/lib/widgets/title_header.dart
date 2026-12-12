import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:main_library/helpers/dimensions_helper.dart';
import 'package:velocity_x/velocity_x.dart';

class TitleHeader extends StatelessWidget {
  final String title;

  const TitleHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title.tr,
      textAlign: TextAlign.start,
      style: Get.textTheme.titleLarge,
    ).p(0).pOnly(
          bottom: DimensionsHelper.paddingSM,
          left: DimensionsHelper.paddingMD,
          right: DimensionsHelper.paddingMD,
          top: DimensionsHelper.paddingMD,
        );
  }
}
