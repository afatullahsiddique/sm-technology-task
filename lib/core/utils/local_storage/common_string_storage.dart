import 'package:shared_preferences/shared_preferences.dart';

class CommonStringStorage {
  CommonStringStorage({required this.sharedPreferences});

  final SharedPreferences sharedPreferences;

  Future<void> setString({required String commonStringKey, required String commonString}) async {
    await sharedPreferences.setString(commonStringKey, commonString);
  }

  Future<String?> getString({required String commonStringKey}) async {
    final commonString = sharedPreferences.getString(commonStringKey);
    return commonString;
  }

  Future<void> removedString({required String commonStringKey}) async {
    await sharedPreferences.remove(commonStringKey);
  }
}