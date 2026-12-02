import 'package:get/get.dart';
import 'package:carepoint/routes.dart';
import 'dart:async';

class SearchingController extends GetxController {
  static const String nextRoute = Routes.searchingSucces;

  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    timer = Timer(Duration(seconds: 5), goTo);
  }
  void goTo() {
    Get.offNamed(nextRoute);
  }

  void cancel() {
    timer?.cancel();
    Get.back();
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose(); 
  }
}