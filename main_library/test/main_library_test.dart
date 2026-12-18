import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:main_library/helpers/localization_helper.dart';
import 'package:main_library/main_library.dart';

void main() {
  test('round-trips an API error through the public library', () {
    final json = {'status': false, 'message': 'Unable to load results'};

    final response = BaseErrorResponse.fromJson(json);

    expect(response.status, isFalse);
    expect(response.message, 'Unable to load results');
    expect(response.toJson(), json);
  });

  group('LocalizationHelper.isLTR', () {
    test('returns true for LTR languages like English, German, French', () {
      Get.locale = const Locale('en');
      expect(LocalizationHelper.isLTR, isTrue);

      Get.locale = const Locale('de');
      expect(LocalizationHelper.isLTR, isTrue);

      Get.locale = const Locale('fr');
      expect(LocalizationHelper.isLTR, isTrue);

      Get.locale = const Locale('es');
      expect(LocalizationHelper.isLTR, isTrue);
    });

    test('returns false for RTL languages like Arabic, Farsi, Hebrew, Urdu', () {
      Get.locale = const Locale('ar');
      expect(LocalizationHelper.isLTR, isFalse);

      Get.locale = const Locale('fa');
      expect(LocalizationHelper.isLTR, isFalse);

      Get.locale = const Locale('he');
      expect(LocalizationHelper.isLTR, isFalse);

      Get.locale = const Locale('ur');
      expect(LocalizationHelper.isLTR, isFalse);
    });
  });
}
