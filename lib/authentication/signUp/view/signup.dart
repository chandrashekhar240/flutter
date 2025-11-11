import 'package:e_commerce_app/authentication/login/view/login.dart';
import 'package:e_commerce_app/authentication/signUp/view_modal/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Signup extends StatelessWidget {
  Signup({super.key});

  final controller = Get.put(SignupController());
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: SafeArea(
                // child: Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.06),
                    Container(
                      width: MediaQuery.sizeOf(context).width,
                      alignment: Alignment.center,
                      child: Text(
                        'Your Store',
                        style: TextStyle(
                          fontFamily: 'DancingScript',
                          fontSize: MediaQuery.sizeOf(context).height * 0.05,
                          fontWeight: FontWeight.w600,
                          color: Color(0XFF4C8055),
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.026),
                    Container(
                      width: MediaQuery.sizeOf(context).width,
                      alignment: Alignment.center,
                      child: Text(
                        'Create Your New Account',
                        style: TextStyle(
                          fontFamily: 'Raleway',
                          fontSize: MediaQuery.sizeOf(context).height * 0.02,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
                    Form(
                      key: formKey,
                      child: Column(
                        children: [
                          _textField(
                            'Your Full Name',
                            Icon(
                              Icons.person,
                              size: 24,
                              color: Color(0XFF4C8055),
                            ),
                            nameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your name';
                              }
                              return null;
                            },
                          ),
                          SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.025,
                          ),
                          _textField(
                            'Your Email',
                            Icon(
                              Icons.mail,
                              size: 24,
                              color: Color(0XFF4C8055),
                            ),
                            emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                              ).hasMatch(value)) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                          ),
                          SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.025,
                          ),
                          _textField(
                            'Your Password',
                            Icon(
                              Icons.lock,
                              size: 24,
                              color: Color(0XFF4C8055),
                            ),
                            passwordController,
                            isPassword: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.025),
                    Obx(
                      () => _signUpButton(
                        context,
                        controller,
                        controller.isLoading.value
                            ? null
                            : () {
                              if (formKey.currentState!.validate()) {
                                controller.register(
                                  nameController.text,
                                  emailController.text,
                                  passwordController.text,
                                );
                              }
                            },
                      ),
                    ),
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                    _forgetPassword(context),
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
                    _lineBreak(context),
                    SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.sizeOf(context).width * 0.13,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          _card(
                            context,
                            Image.asset(
                              'assets/images/google.png',
                              width: MediaQuery.sizeOf(context).width * 0.065,
                            ),
                          ),
                          _card(
                            context,
                            Image.asset(
                              'assets/images/facebook_logo.png',
                              width: MediaQuery.sizeOf(context).width * 0.12,
                            ),
                          ),
                          _card(
                            context,
                            Image.asset(
                              'assets/images/apple_logo.png',
                              width: MediaQuery.sizeOf(context).width * 0.065,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // ),
              ),
            ),
            Positioned(
              bottom: MediaQuery.sizeOf(context).height * 0.015,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?  ',
                      style: TextStyle(color: Colors.grey[500]),
                    ),
                    GestureDetector(
                      onTap: () => Get.off(LogIn()),
                      child: Text(
                        'LogIn',
                        style: TextStyle(
                          color: Color(0XFF4C8055),
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _textField(
  String label,
  Icon icon,
  TextEditingController controller, {
  String? Function(String?)? validator,
  bool isPassword = false,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: TextFormField(
      controller: controller,
      obscureText: isPassword,
      validator: validator,
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0XFFDCE8E0),
        focusColor: Color(0XFFDCE8E0),
        prefixIcon: icon,
        labelText: label,
        labelStyle: TextStyle(
          color: Color(0xFF4C8055),
          fontWeight: FontWeight.w500,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto, // smooth float
        floatingLabelStyle: TextStyle(
          color: Color(0xFF4C8055),
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: Color(0XFF4C8055)),
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: Colors.red),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 1, color: Colors.red),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}

Widget _signUpButton(context, SignupController controller, onPressed) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20),
    child: SizedBox(
      width: MediaQuery.sizeOf(context).width,
      // height: MediaQuery.sizeOf(context).height * 0.04,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Color(0XFF4C8055)),
          padding: WidgetStatePropertyAll(EdgeInsets.all(12)),
        ),
        child: Obx(
          () =>
              controller.isLoading.value
                  ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                  : Text(
                    'SignUp',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
        ),
      ),
    ),
  );
}

Widget _forgetPassword(context) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20),
    child: SizedBox(
      width: MediaQuery.sizeOf(context).width,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: Theme(
              data: Theme.of(context).copyWith(
                listTileTheme: ListTileThemeData(
                  horizontalTitleGap: 0,
                ), // reduce gap
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 0),
                leading: Checkbox(value: false, onChanged: (val) {}),
                title: Text('Remember Me'),
              ),
            ),
          ),
          Text(
            'Forgot PassWord ?',
            style: TextStyle(
              color: Color(0XFF4C8055),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _lineBreak(context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    // child: Expanded(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: MediaQuery.sizeOf(context).width * 0.012,
      children: <Widget>[
        Container(
          width: MediaQuery.sizeOf(context).width * 0.26,
          height: 1,
          color: Colors.grey[500],
        ),
        Text(
          'Or Continue With',
          style: TextStyle(
            color: Colors.grey[500],
            fontSize: MediaQuery.sizeOf(context).height * 0.018,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          width: MediaQuery.sizeOf(context).width * 0.26,
          height: 1,
          color: Colors.grey[500],
        ),
      ],
    ),
    // ),
  );
}

Widget _card(context, Image image) {
  return Card(
    color: Colors.grey[100],
    elevation: 1,
    shadowColor: Colors.black54,
    shape: CircleBorder(),
    // clipBehavior: Clip.antiAlias,
    child: SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.16,
      height: MediaQuery.sizeOf(context).width * 0.16,
      child: Center(child: image),
    ),
  );
}
