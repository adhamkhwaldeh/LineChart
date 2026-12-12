import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

VerticalDivider verticalDivider = VerticalDivider(
  // thickness: 2,
  width: Get.theme.inputDecorationTheme.enabledBorder?.borderSide.width,
  color: Colors.grey,
);

Divider divider = Divider(
  // thickness: 2,
  height: Get.theme.inputDecorationTheme.enabledBorder?.borderSide.width,
  color: Get.theme.inputDecorationTheme.enabledBorder?.borderSide.color,
);

Divider darkDivider = Divider(
  height: Get.theme.inputDecorationTheme.enabledBorder?.borderSide.width,
  color: Get.textTheme.titleSmall?.color,
);

// class SeparatorWidget extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Get.theme.inputDecorationTheme.enabledBorder.borderSide.color,
//       height: Get.theme.inputDecorationTheme.enabledBorder.borderSide.width,
//     );
//   }
// }
