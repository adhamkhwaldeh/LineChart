enum AppThemeEnum { dark, light, defaultTheme }

extension TAppThemeExtension on AppThemeEnum {
  String get name {
    switch (this) {
      case AppThemeEnum.dark:
        return 'DARK';
      case AppThemeEnum.light:
        return 'LIGHT';
      case AppThemeEnum.defaultTheme:
        return 'DEFAULT';
    }
  }
}
