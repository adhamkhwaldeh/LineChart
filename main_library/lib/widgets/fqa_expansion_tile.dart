import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';
import 'package:main_library/helpers/dimensions_helper.dart';

// ignore: must_be_immutable
class FQAExpansionTile extends HookWidget {
  final String title;
  final String content;
  ValueNotifier<bool> expansion;

  FQAExpansionTile({
    super.key,
    required this.title,
    required this.content,
    required this.expansion,
  });

  final titleStyle = Get.textTheme.titleMedium?.copyWith(
    fontWeight: FontWeight.w600,
    fontSize: 16,
  );

  final contentStyle = Get.textTheme.titleMedium;

  final expandIcon = const Icon(
    Icons.add,
    color: Color(0xFFBABABA),
    size: 16,
  );

  final collapseIcon = const Icon(
    Icons.remove,
    color: Color(0xFFBABABA),
    size: 16,
  );

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      childrenPadding: const EdgeInsets.all(0),
      // EdgeInsets.only(
      // left: DimensionsHelper.paddingLg,
      // right: DimensionsHelper.paddingLg,
      // ),
      tilePadding: EdgeInsets.only(
        left: DimensionsHelper.paddingMD,
        right: DimensionsHelper.paddingMD,
      ),
      title: Text(
        title,
        style: titleStyle,
      ),
      trailing: expansion.value ? collapseIcon : expandIcon,
      onExpansionChanged: (value) {
        expansion.value = value;
      },
      backgroundColor: Colors.transparent,
      children: <Widget>[
        ListTile(
          title: Text(
            content,
            style: contentStyle,
          ),
        ),
      ],
    );
  }
}
