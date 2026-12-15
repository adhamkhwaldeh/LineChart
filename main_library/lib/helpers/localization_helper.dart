import 'package:get_x_master/get_x_master.dart';
import 'package:intl/intl.dart';

class LocalizationHelper {

  static bool get isLTR => !Bidi.isRtlLanguage(Get.locale?.languageCode ?? '');

  static bool isRTL(String text) {
    final rtlChars = RegExp(
      r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF\u0590-\u05FF]',
    );
    return rtlChars.hasMatch(text);
  }
}
