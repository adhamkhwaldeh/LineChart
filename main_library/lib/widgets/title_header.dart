import 'package:get_x_master/get_x_master.dart';
import 'package:main_library/helpers/dimensions_helper.dart';

class TitleHeader extends StatelessWidget {
  final String title;

  const TitleHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title.tr,
      textAlign: TextAlign.start,
      style: Get.textTheme.titleLarge,
    ).paddingOnly(
          bottom: DimensionsHelper.paddingSM,
          left: DimensionsHelper.paddingMD,
          right: DimensionsHelper.paddingMD,
          top: DimensionsHelper.paddingMD,
        );
  }
}
