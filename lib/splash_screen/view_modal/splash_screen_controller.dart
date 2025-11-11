import 'package:e_commerce_app/authentication/login/view/login.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  void navigateTo() {
    Get.off(LogIn());
  }
}
