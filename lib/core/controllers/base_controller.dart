import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class BaseController extends GetxController {
  var isLoading = false.obs;

  void onDetached() {
    // TODO: implement onDetached
  }

  void onInactive() {
    // TODO: implement onInactive
  }

  void onPaused() {
    // TODO: implement onPaused
  }

  void onResumed() {
    // TODO: implement onResumed
  }

  @mustCallSuper
  @override
  onInit() async {
    super.onInit();
  }

  void onHidden() {
    // TODO: implement onHidden
  }
}
