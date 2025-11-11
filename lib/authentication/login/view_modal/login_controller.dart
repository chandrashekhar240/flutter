// import 'package:e_commerce_app/bottom_navBar/view/bottom_navigation_bar.dart';
import 'package:e_commerce_app/welcome/view/welcome_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final errorMessage = ''.obs;
  final isLoading = false.obs;

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      await userCredential.user!.reload();
      Get.snackbar(
        'Success',
        'User Logged In Successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      // errorMessage.value = '';
      Get.off(WelcomeScreen());
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error: $e');
      String errorMsg = 'An error occurred during login';

      switch (e.code) {
        case 'wrong-password':
          errorMsg = 'The password provided is incorrect.';
          break;
        case 'user-not-found':
          errorMsg = 'User not found. Please check your email and password.';
          break;
        // case 'email-password-not-match':
        //   errorMsg = 'Email and password do not match';
        //   break;
        default:
          errorMsg = 'Login failed: ${e.message}';
      }

      errorMessage.value = errorMsg;
      Get.snackbar(
        'Error',
        errorMsg,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    } catch (e) {
      print('Error: $e');
      Get.snackbar(
        'Error',
        'An unexpected error occurred. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // void bottomBar() {
  //   // Get.off(CustomBottomNavigationBar());
  //   Get.off(WelcomeScreen());
  // }
}
