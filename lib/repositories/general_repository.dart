import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:enpal_assignment/data/responses/sign_in_response.dart';

@lazySingleton
class GeneralRepository {
  final SharedPreferences sharedPreferences;

  static const String _userTag = "User_Tag";

  Future<void> setLoggedUser(SignInResponse loggedUser) async {
    await sharedPreferences.setString(_userTag, json.encode(loggedUser));
  }

  Future<SignInResponse?> getLoggedUser() async {
    String? user = sharedPreferences.getString(_userTag);
    if ((user?.isNotEmpty ?? false) == true) {
      return SignInResponse.fromJson(
          Map<String, dynamic>.from(json.decode(user!)));
    }
    return null;
  }

  void clearLoggedUser() async {
    await sharedPreferences.remove(_userTag);
  }

  static const String _appNotificationTag = "appNotificationTag";

  static const String _appThemeTag = "appThemeTag";

  static const String _appLocalizationTag = "appLocalizationTag";

  GeneralRepository(this.sharedPreferences);

  bool? isDarkTheme() => sharedPreferences.getBool(_appThemeTag);

  void setDarkTheme(bool isDarkTheme) =>
      sharedPreferences.setBool(_appThemeTag, isDarkTheme);

  bool isNotification() =>
      sharedPreferences.getBool(_appNotificationTag) ?? true;

  void setNotification(bool isDarkTheme) =>
      sharedPreferences.setBool(_appNotificationTag, isDarkTheme);

  String? getLocaleCode() => sharedPreferences.getString(_appLocalizationTag);

  void settLocaleCode(String localeCode) =>
      sharedPreferences.setString(_appLocalizationTag, localeCode);
}
