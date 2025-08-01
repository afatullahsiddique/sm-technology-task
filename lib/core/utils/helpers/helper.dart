import 'package:code/core/utils/local_storage/store_key_const.dart';
import 'package:code/modules/login/models/login_model.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../local_storage/local_storage_service.dart';


class Helper {
  static String getDateByFormat(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static Future<LoginModel> loginData() async {
    final localStorageData =
    await LocalStorageService.getData(storeKey: StoreKeyConst.loginKay);

    var data = LoginModel.fromRawJson(localStorageData!);
    return data!;
  }

  static Future<String> username() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    print(prefs.getString('usernameKey'));
    return prefs.getString('usernameKey')!;
  }

  // static Future<void> launchURL(String url) async {
  //   if (Platform.isAndroid) {
  //     if (!await launchUrl(Uri.parse(url),
  //         mode: LaunchMode.externalApplication)) {
  //       throw Exception('Could not launch $url');
  //     }
  //   } else {
  //     if (!await launchUrl(
  //       Uri.parse(url),
  //       mode: LaunchMode.externalApplication,
  //     )) {
  //       throw Exception('Could not launch $url');
  //     }
  //   }
  // }

  static double calculateAttendance(double value, int capacity) {
    const double valueMin = 0;
    const double attendanceMin = 0;
    const double attendanceMax = 100;

    // Perform linear interpolation
    double attendance = ((value - valueMin) *
            (attendanceMax - attendanceMin) /
            (capacity - valueMin)) +
        attendanceMin;

    // Ensure attendance doesn't exceed maximum
    attendance = attendance.clamp(attendanceMin, attendanceMax);

    return attendance;
  }

  static double calculateSlides(int value, int capacity) {
    double attendance = (value / capacity) * 100;
    return attendance / 100;
  }

  static bool dateTimeDifferent(String dateS, String timeS) {
    DateTime date = DateFormat("yyyy-MM-dd").parse(dateS);
    DateTime time = DateFormat("HH:mm:ss").parse(timeS);

    DateTime combinedDateTime = DateTime(date.year, date.month, date.day, time.hour, time.minute, time.second);

    DateTime currentTime = DateTime.now();
    Duration difference = combinedDateTime.difference(currentTime);

    return !difference.inMinutes.isNegative && difference.inMinutes >= 480;
  }

  // static void showhDialog(
  //   BuildContext context,
  // ) {
  //   showDialog(
  //       barrierDismissible: false,
  //       context: context,
  //       builder: (_) {
  //         return WillPopScope(
  //             onWillPop: () async {
  //               return false;
  //             },
  //             child: Center(
  //               child: CircularProgressIndicator(
  //                 color: ColorManager.whiteColor,
  //               ),
  //             ));
  //       });
  // }
}
