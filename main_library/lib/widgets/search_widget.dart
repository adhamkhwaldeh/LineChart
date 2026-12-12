import 'package:get_x_master/get_x_master.dart';
import 'package:main_library/get_localization/base_l10s.dart';
import 'package:main_library/helpers/main_image_asset_helper.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class SearchWidget extends HookWidget {
  final ValueChanged<String> onChanged;
  final TextEditingController controller;
  const SearchWidget({
    required this.onChanged,
    required this.controller,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final hideClear = useState<bool>(controller.value.text.isBlank != false);

    return Container(
      // height: 45,
      // color: Colors.black,
      alignment: Alignment.topCenter,
      // padding: EdgeInsets.only(
      //   left: DimensionsHelper.paddingXMD,
      //   right: DimensionsHelper.paddingXMD,
      //   top: DimensionsHelper.paddingMdLg,
      // ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: TextField(
          textAlign: TextAlign.start,
          textAlignVertical: TextAlignVertical.center,
          textInputAction: TextInputAction.search,
          controller: controller,
          decoration: InputDecoration(
            hintText: BaseL10S.search.tr,
            hintStyle: Get.textTheme.titleSmall,
            alignLabelWithHint: true,
            // isDense: true,
            // contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 0,
              horizontal: 0,
            ),
            filled: true,
            fillColor: const Color(0xFFEDEFF6),
            prefixIcon: IconButton(
              icon: ImageIcon(
                AssetImage(
                  MainImageAssetsHelper.icSearch_24dp,
                  package: MainImageAssetsHelper.mainLibrary,
                ),
                size: 15,
                // color: Get.theme.primaryColor,
                // Icons.arrow_back_ios,
                // size: 20,
                color: const Color(0xFFAAADC3), //Colors.grey,
              ),
              onPressed: () {},
            ),
            // prefixIconConstraints: BoxConstraints(
            //   minHeight: 28,
            //   minWidth: 28,
            //   maxHeight: 42,
            //   maxWidth: 42,
            // ),
            suffixIcon:
                hideClear
                    .value //(controller.text.isBlank ?? true)
                ? null
                : IconButton(
                    icon: const Icon(
                      Icons.close,
                      size: 15,
                      // color: Get.theme.primaryColor,
                      // Icons.arrow_back_ios,
                      // size: 20,
                      color: Color(0xFFAAADC3), //Colors.grey,
                    ),
                    onPressed: () {
                      hideClear.value = true;
                      controller.text = "";
                      onChanged.call("");
                    },
                  ),
            border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              gapPadding: 0,
              borderSide: BorderSide.none,
            ),
            enabledBorder: const OutlineInputBorder(
              // borderRadius: BorderRadius.all(Radius.circular(12.0)),
              borderSide: BorderSide.none,
            ),
            focusedBorder: const OutlineInputBorder(
              // borderRadius: BorderRadius.all(
              //   Radius.circular(4.0),
              // ),
              // borderSide: BorderSide(color: Colors.green, width: 2),
              borderSide: BorderSide.none,
            ),
          ),
          onChanged: (value) {
            hideClear.value = value.isBlank == true;
            controller.text = value;
            onChanged.call(value);
          },
        ),
      ),
    );
  }
}
