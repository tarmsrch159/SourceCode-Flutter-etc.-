import 'package:shared_preferences/shared_preferences.dart';

Future<void> prefsSetString(key, value) async {
  // Obtain shared preferences.
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  // Save an String value to 'action' key.
  await prefs.setString(key, value);
}

Future<void> prefsSetBool(key, value) async {
  // Obtain shared preferences.
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  // Save an String value to 'action' key.
  await prefs.setBool(key, value);
}

Future<String> prefsGetString(key) async {
  // Obtain shared preferences.
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  // Try reading data from the 'action' key. If it doesn't exist, returns "".
  final String prefsString = prefs.getString(key) ?? "";
  return prefsString;
}

Future<bool> prefsGetBool(key) async {
  // Obtain shared preferences.
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final bool prefsBool = prefs.getBool(key) ?? true;
  return prefsBool;
}

Future<bool> prefsGetNewBool(key) async {
  // Obtain shared preferences.
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final bool prefsBool = prefs.getBool(key) ?? false;
  return prefsBool;
}
