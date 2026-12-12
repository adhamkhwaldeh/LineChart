import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:main_library/data/enums/app_language_enum.dart';
import 'package:main_library/get_localization/base_l10s.dart';

class ChangeLanguageDialog extends HookWidget {
  final Function(String localeCode)? onLocaleChange;
  const ChangeLanguageDialog({super.key, this.onLocaleChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width * 0.6,
      color: Get.theme.colorScheme.surface,
      child: Column(
        children: [
          RadioListTile<String>(
            title: Align(
              alignment: Alignment.topLeft,
              child: Text(
                BaseL10S.english.tr,
                style: Get.textTheme.titleMedium,
              ),
            ),
            groupValue: Get.locale?.languageCode,
            value: AppLanguageEnum.english.langCode,
            onChanged: (value) {
              Get.updateLocale(Locale(AppLanguageEnum.english.langCode));
              onLocaleChange?.call(AppLanguageEnum.english.langCode);
              Get.back(closeOverlays: true);
            },
          ),
          RadioListTile<String>(
            title: Text(BaseL10S.arabic.tr, style: Get.textTheme.titleMedium),
            groupValue: Get.locale?.languageCode,
            value: AppLanguageEnum.arabic.langCode,
            onChanged: (value) {
              Get.updateLocale(Locale(AppLanguageEnum.arabic.langCode));
              onLocaleChange?.call(AppLanguageEnum.arabic.langCode);
              Get.back(closeOverlays: true);
            },
          ),
        ],
      ),
    );
  }
}
