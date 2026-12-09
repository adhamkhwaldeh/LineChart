enum AppLanguageEnum {
  arabic,
  english,
  defaultLanguage,
}

extension TAppThemeExtension on AppLanguageEnum {
  String get name {
    switch (this) {
      case AppLanguageEnum.arabic:
        return 'ARABIC';
      case AppLanguageEnum.english:
        return 'ENGLISH';
      case AppLanguageEnum.defaultLanguage:
        return 'DEFAULT';
      default:
        return "";
    }
  }

  String get langCode {
    switch (this) {
      case AppLanguageEnum.arabic:
        return 'ar';
      case AppLanguageEnum.english:
        return 'en';
      case AppLanguageEnum.defaultLanguage:
        return 'en';
      default:
        return "";
    }
  }
}
