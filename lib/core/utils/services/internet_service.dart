import 'package:connectivity_plus/connectivity_plus.dart';

import '../helpers/logger_helper.dart';

ConnectivityResult connectivityResult = ConnectivityResult.none;

class InternetService {
  Connectivity connectivity = Connectivity();

  initCheck() {
    connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      connectivityResult =
          result.isNotEmpty ? result.last : ConnectivityResult.none;
      logger.i('CInternet Checking $connectivityResult');
    });
  }

  bool connectivityCheck() {
    logger.i('CInternet Checking $connectivityResult');
    if (connectivityResult == ConnectivityResult.wifi) {
      return true;
    } else if (connectivityResult == ConnectivityResult.mobile) {
      return true;
    }
    else if (connectivityResult == ConnectivityResult.none) {
      return false;
    } else {
      return false;
    }
  }
}
