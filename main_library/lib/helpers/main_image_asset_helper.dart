import 'package:main_library/helpers/localization_helper.dart';

class MainImageAssetsHelper {
  static const String mainLibrary = 'main_library';

  static String get icArrowBack24dp => LocalizationHelper.isLTR
      ? "assets/images/ic_arrow_back_24dp.png"
      : "assets/images/ic_arrow_forward_24dp.png";

  static String get icArrowForward24dp => LocalizationHelper.isLTR
      ? "assets/images/ic_arrow_forward_24dp.png"
      : "assets/images/ic_arrow_back_24dp.png";

  static String icSearch_24dp = "assets/images/ic_search_24dp.png";
}
