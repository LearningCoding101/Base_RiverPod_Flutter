import 'package:shared_preferences/shared_preferences.dart';

class LocalStoreUtil {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  /// Get a string value
  static Future<String?> getString(String key) async {
    await init();
    return _prefs!.getString(key);
  }

  /// Save a boolean value
  static Future<bool> setBool(String key, bool value) async {
    await init();
    return _prefs!.setBool(key, value);
  }

  /// Get a boolean value
  static Future<bool?> getBool(String key) async {
    await init();
    return _prefs!.getBool(key);
  }

  /// Save an integer value
  static Future<bool> setInt(String key, int value) async {
    await init();
    return _prefs!.setInt(key, value);
  }

  /// Get an integer value
  static Future<int?> getInt(String key) async {
    await init();
    return _prefs!.getInt(key);
  }

  /// Remove a value
  static Future<bool> remove(String key) async {
    await init();
    return _prefs!.remove(key);
  }

  /// Clear all values
  static Future<bool> clear() async {
    await init();
    return _prefs!.clear();
  }
}
