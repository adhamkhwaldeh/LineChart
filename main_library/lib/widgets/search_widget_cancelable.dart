import 'dart:developer';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:main_library/base/use_debounced_action_params.dart';
import 'package:main_library/get_localization/base_l10s.dart';
import 'package:main_library/helpers/dimensions_helper.dart';
import 'package:main_library/helpers/main_image_asset_helper.dart';

// import 'package:property_man/helpers/image_assets_helper.dart';
// import 'package:property_man_core/get_localization/l10S.dart';

class SearchWidgetCancelable extends HookWidget {
  // final ValueChanged<String> onChanged;
  final ValueNotifier<String> query;
  const SearchWidgetCancelable({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    TextEditingController textEditingController = useTextEditingController(
      text: query.value,
    );

    useEffect(() {
      if (textEditingController.text != query.value) {
        textEditingController.text = query.value;
      }
      // Always try to set selection after potential text change
      textEditingController.selection = TextSelection.fromPosition(
        TextPosition(offset: textEditingController.text.length),
      );
      return () {};
    }, [query.value]);

    final searchDebounce = useDebouncedActionParams(
      useCallback((String value) {
        final currentValue = value;
        // Only update if the value actually changed from the debounced query
        if (query.value != currentValue) {
          log("Debounced search triggered: $currentValue");
          log("useDebounced");
          query.value = currentValue;
        }
      }, [query, query.value]),
      const Duration(milliseconds: 300),
    );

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
            searchDebounce(value); //?.call(value);
            // query.value = value;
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
