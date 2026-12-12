import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:main_library/get_localization/base_l10s.dart';
import 'package:main_library/helpers/dimensions_helper.dart';
import 'package:main_library/helpers/main_image_asset_helper.dart';

// import 'package:property_man/helpers/image_assets_helper.dart';
// import 'package:property_man_core/get_localization/l10S.dart';

class SearchWidgetChangeCancelable extends HookWidget {
  final Function(String query) onChanged;

  const SearchWidgetChangeCancelable({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    var query = useState<String>("");
    var textEditingController = useTextEditingController(text: query.value);

    useEffect(() {
      textEditingController.selection = TextSelection.fromPosition(
        TextPosition(offset: query.value.length),
      );
      onChanged.call(query.value);
      return () {};
    }, [query.value]);

    return Container(
      height: 45,
      // color: Colors.black,
      alignment: Alignment.topCenter,
      // padding: EdgeInsets.only(
      //   left: DimensionsHelper.paddingXMD,
      //   right: DimensionsHelper.paddingXMD,
      //   top: DimensionsHelper.paddingMdLg,
      // ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: TextFormField(
          textAlign: TextAlign.start,
          textAlignVertical: TextAlignVertical.center,
          controller: textEditingController,
          textInputAction: TextInputAction.search,
          style: Get.textTheme.titleMedium?.copyWith(color: Colors.black38),
          decoration: InputDecoration(
            hintText: BaseL10S.search.tr,
            hintStyle: Get.textTheme.titleMedium?.copyWith(color: Colors.grey),
            alignLabelWithHint: true,
            isDense: true,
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
                  package: 'main_library',
                ),
                size: 15,
                // color: Get.theme.primaryColor,
                // Icons.arrow_back_ios,
                // size: 20,
                color: const Color(0xFFAAADC3), //Colors.grey,
              ),
              onPressed: () {},
            ),
            suffixIcon: (query.value.isBlank ?? true)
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
                      textEditingController.text = "";
                      query.value = "";
                      // onChanged.call("");
                    },
                  ),
            // prefixIconConstraints: BoxConstraints(
            //   minHeight: 28,
            //   minWidth: 28,
            //   maxHeight: 42,
            //   maxWidth: 42,
            // ),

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
            // textEditingController.text = value;
            query.value = value;
            // onChanged.call(value);
          },
        ),
      ),
    ).paddingOnly(
      left: DimensionsHelper.paddingXMD,
      right: DimensionsHelper.paddingXMD,
      top: DimensionsHelper.paddingXMD,
      bottom: DimensionsHelper.paddingXMD,
    );
  }
}
