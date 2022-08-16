import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? prefs;

class Preferences {
  static String darkThemePref = "DarkThemePref"; //user logged in status
  static String loginPref = "LoginPref"; //user logged in status
  static String emailPref = "EmailPref"; //user email id prefs
  //static String DarkTheme
}

Future<int> getIntPrefs(String key) async {
  prefs = await SharedPreferences.getInstance();
  return prefs?.getInt(key) ?? 0;
}

Future<bool> setIntPrefs(String key, int value) async {
  prefs = await SharedPreferences.getInstance();
  return prefs!.setInt(key, value);
}

Future<String> getStringPrefs(String key) async {
  prefs = await SharedPreferences.getInstance();
  return prefs?.getString(key) ?? '';
}

Future<bool> setStringPrefs(String key, String value) async {
  prefs = await SharedPreferences.getInstance();
  return prefs!.setString(key, value);
}

Future<bool> getBoolPrefs(String key) async {
  prefs = await SharedPreferences.getInstance();
  return prefs?.getBool(key) ?? false;
}

Future<bool> setBoolPrefs(String key, bool value) async {
  prefs = await SharedPreferences.getInstance();
  return prefs!.setBool(key, value);
}


/*

* */