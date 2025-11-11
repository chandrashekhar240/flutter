import 'package:e_commerce_app/authentication/login/view/login.dart';
import 'package:e_commerce_app/welcome/view/welcome_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> register(String name, String email, String password) async {
    print(
      'Registering user with name: $name, email: $email, password: $password',
    );

    isLoading.value = true;
    errorMessage.value = '';

    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      await userCredential.user!.updateDisplayName(name);
      await userCredential.user!.reload();

      print('User registered successfully with name: $name, email: $email');
      Get.snackbar(
        'Success',
        'Account created successfully!',
        backgroundColor: const Color(0XFF4C8055),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      Get.offAll(() => WelcomeScreen());
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error: $e');
      String errorMsg = 'An error occurred during registration';

      switch (e.code) {
        case 'weak-password':
          errorMsg = 'The password provided is too weak.';
          break;
        case 'email-already-in-use':
          errorMsg = 'An account already exists for that email.';
          break;
        case 'invalid-email':
          errorMsg = 'Please enter a valid email address.';
          break;
        case 'operation-not-allowed':
          errorMsg = 'Email/password accounts are not enabled.';
          break;
        default:
          errorMsg = 'Registration failed: ${e.message}';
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
      print('General Error: $e');
      errorMessage.value = 'An unexpected error occurred';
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

  void loginPage() {
    Get.to(() => LogIn());
  }
}
