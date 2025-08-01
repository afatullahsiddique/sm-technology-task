import 'package:shared_preferences/shared_preferences.dart';

class CommonObjStorage {
  CommonObjStorage({required this.sharedPreferences});

  final SharedPreferences sharedPreferences;

  Future<void> setData({required dynamic obj, required String storeKey}) async {
    await sharedPreferences.setString(storeKey, obj.toRawJson());
  }

  Future<String?> getData({required String storeKey}) async{
    final obj = sharedPreferences.getString(storeKey);
    if (obj != null) {
      return obj;
    } else {
      return null;
    }
  }

  Future<void> removedData({required String storeKey}) async {
    await sharedPreferences.remove(storeKey);
  }
}
