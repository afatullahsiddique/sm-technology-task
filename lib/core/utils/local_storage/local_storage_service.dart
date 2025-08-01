import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static Future<void> setData({dynamic obj,String? data, required String storeKey}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(storeKey, data ?? obj.toRawJson());
  }

  static Future<String?> getData({required String storeKey}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final obj = prefs.getString(storeKey);
    print(obj);
    if (obj != null) {
      return obj;
    } else {
      return null;
    }
  }

  static Future<void> removedData({required String storeKey}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(storeKey);
  }
}
