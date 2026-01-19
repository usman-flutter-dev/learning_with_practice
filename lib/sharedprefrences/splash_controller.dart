import 'package:flutter_app/sharedprefrences/home.dart';
import 'package:flutter_app/sharedprefrences/login.dart';
import 'package:flutter_app/sharedprefrences/sp_helper_class.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    checkLogin();
  }

  void checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));
    bool loggedIn = await Prefs.getLogin();
    if (loggedIn) {
      Get.offAll(() => HomeScreen());
    } else {
      Get.offAll(() => LoginScreen());
    }
  }
}
